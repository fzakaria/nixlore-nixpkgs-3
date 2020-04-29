From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.ldap is broken
Date: Wed, 29 Apr 2020 11:02:16 +0000
Message-ID: <86305.c621129942@nixpkgs.nixlore.dev>
In-Reply-To: <86305@nixpkgs.nixlore.dev>
References: <86305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86305#issuecomment-621129942
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, we don't actually use the openldap module in our infrastructure, we have our own slapd module. But since I know *some* minor details about slapd, let me explain why I didn't bother using the upstream module.

First off, slapd supports multiple databases. While this seems like a minor detail, it's important for the OLC. slapd identifies the databases by their suffix (like `dc=example,dc=com`). If the suffix is the hardcoded value of `cn=config`, this database becomes the OLC (Online configuration). This database allows configuration changes without any downtime and deprecates the configuration file (iirc).
The OLC situation is the main difference, as we have a `slapd.service` and a `slapd-olc.service` which uses the standard LDAP tools and writes to the OLC without slapd going down.
The OLC is created with a custom prestart:
```shell
        set -e
        set -u
        configDir='/var/lib/${cfg.dataDirName}/{0}config'
        if ! [ -d "$configDir/cn=config" ]; then
          # We use PrivateTmp anyway
          configFile=/tmp/config
          touch "$configFile"
          chmod 600 "$configFile"

          if ! [ -r "${cfg.olcAdminPwFile}" ]; then
            echo "${cfg.olcAdminPwFile} is missing"
            exit 1
          fi
          pw="$(cat "${cfg.olcAdminPwFile}" | tr -d '[:space:]')"

          (
            echo "database config"
            echo "rootdn \"${cfg.olcAdminDN}\""
            echo "rootpw \"$pw\""
          ) > "$configFile"

          ${pkgs.openldap.out}/bin/slaptest -F "$configDir" -f "$configFile"
          rm -f "$configFile"
        fi
```

As you can see from this example, we store our databases in `/var/lib` (hence we are able to use `StateDirectory` and store it in a structure supporting multiple databases. Also, the preStart contains no `slaptest` for configuration tests (just for OLC creation) because syntax checks are actually performed by slapd when the OLC data is written using `ldapmodify`.
If you attempt to write an invalid ACL, for example, slapd fails with an implementation-specific error code.

For systemd option (apart from my regular confinement options), these may be of interest:
```nix
{
        ProtectSystem = "strict"; # No /var/db
        PrivateTmp = true; # For olc creation
        StateDirectory = map (db: "${cfg.dataDirName}/${db}") (remove "{-1}frontend" (attrNames (filterAttrs (k: v: v.needsDirectory) allDatabases))); # Ensure databases
        RuntimeDirectory = "slapd"; # For the ldapi socket

        User = "openldap"; # Do not start as root at all!
        Group = "openldap";

        CapabilityBoundingSet = "CAP_NET_BIND_SERVICE";
        AmbientCapabilities = "CAP_NET_BIND_SERVICE";
}
```

Hope this helps. While I doubt I will ever have the motivation to upstream my module, I can certainly give you the needed information and code snippets to create an upstream-worthy version of it ;)
