From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases & ensureUsers options
Date: Sat, 02 Mar 2019 21:07:23 +0000
Message-ID: <56720.c468960374@nixpkgs.nixlore.dev>
In-Reply-To: <56720@nixpkgs.nixlore.dev>
References: <56720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56720#issuecomment-468960374
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, pretty simple! The only thing I'm worrying is that it will generate errors in logs (database already exists, role already exists), even that service boots OK.

On the other hand, when there will be real configuration error, it won't be visible after deploy. So I'd propose to remove `|| true` to make service fail when configuration is incorrect. These options shouldn't be used for adding role permission dynamically.

I've sketched (untested, but based on my config) how I'd like to see the SQL generation part:
```
# nix eval '(import ./this-file.nix)' --raw
let
  pkgs = import <nixpkgs> {};
  lib = pkgs.lib;
  inherit (lib) flip;
  
  cfg = {
      superUser = "postgres";
      ensureDatabases = [ "redmine" ];
      ensureUsers = [
          { name = "redmine";
            roleAttributes = "LOGIN NOCREATEDB NOCREATEROLE";
            ensurePermissions = { "redmine.*" = "ALL PRIVILEGES"; };
          }
      ];
  };

  script = ''
    PSQL="${pkgs.sudo}/bin/sudo -u ${cfg.superUser} psql"

    function createUser {
        local user="$1"
        local attributes="$2"
        if $( $PSQL -tAc "SELECT 1 FROM pg_roles WHERE rolname='$user'" | grep -q 1 ); then
          $PSQL -tAc "ALTER ROLE $user WITH $attributes"
        else
          $PSQL -tAc "CREATE ROLE $user WITH $attributes"
        fi
    }
    function createDB {
        local db="$1"
        $PSQL -tAc "SELECT 1 FROM pg_database WHERE datname = '$db'" | grep -q 1 \
            || $PSQL -tAc "CREATE DATABASE \"$db\""
    }
  '' + lib.concatStringsSep "\n" (
       map (db: ''createDB "${db}"'') cfg.ensureDatabases
    ++ map (user: ''createUser ${user.name} "${user.roleAttributes}"'') cfg.ensureUsers
    ++ flip lib.concatMap cfg.ensureUsers (user:
            flip lib.mapAttrsToList user.ensurePermissions (db: permissions:
                ''$PSQL -tAc "GRANT ${permissions} ON ${db} TO ${user.name}"''
            )
       )
  );
in script
```
It generates following Bash code:
```
PSQL="/nix/store/hy1k7xgjggn3yvafi7wlcqdg42s6byc2-sudo-1.8.26/bin/sudo -u postgres psql"

function createUser {
    local user="$1"
    local attributes="$2"
    if $( $PSQL -tAc "SELECT 1 FROM pg_roles WHERE rolname='$user'" | grep -q 1 ); then
      $PSQL -tAc "ALTER ROLE $user WITH $attributes"
    else
      $PSQL -tAc "CREATE ROLE $user WITH $attributes"
    fi
}
function createDB {
    local db="$1"
    $PSQL -tAc "SELECT 1 FROM pg_database WHERE datname = '$db'" | grep -q 1 \
        || $PSQL -tAc "CREATE DATABASE \"$db\""
}
createDB "redmine"
createUser redmine "LOGIN NOCREATEDB NOCREATEROLE"
$PSQL -tAc "GRANT ALL PRIVILEGES ON redmine.* TO redmine"
```
