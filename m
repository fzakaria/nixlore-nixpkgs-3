From: "LisannaAtHome" <LisannaAtHome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: mysql ensureUsers should allow hostname
Date: Wed, 15 Nov 2017 07:08:07 +0000
Message-ID: <31592.c344504939@nixpkgs.nixlore.dev>
In-Reply-To: <31592@nixpkgs.nixlore.dev>
References: <31592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31592#issuecomment-344504939
X-GitHub-Login: LisannaAtHome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what you mean, sorry if I wasn't clear before. The implementation of ensureUsers looks like this:
<pre>
${concatMapStrings (user:
  ''
    ( echo "CREATE USER IF NOT EXISTS '${user.name}'@'localhost' IDENTIFIED WITH ${if mysql == pkgs.mariadb then "unix_socket" else "auth_socket"};"
      ${concatStringsSep "\n" (mapAttrsToList (database: permission: ''
      echo "GRANT ${permission} ON ${database} TO '${user.name}'@'localhost';"
      '') user.ensurePermissions)}
    ) | ${mysql}/bin/mysql -u root -N
  '') cfg.ensureUsers}
</pre>

I'm suggesting that an ability to specify something other than "localhost" during the CREATE USER step would be useful, since frequently a database will need to be accessed from users outside the local system.
