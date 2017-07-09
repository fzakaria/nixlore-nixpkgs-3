From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opendkim: unix domain sockets
Date: Sun, 09 Jul 2017 15:17:00 +0000
Message-ID: <27260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27260
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar 

# issue 
can we have a default `opendkim.conf` file instead of passing a `types.path` configuration file?

# our usage

at nixcloud we are currently creating a default mail abstraction and we are using opendkim with unix domain sockets but your opendkim abstraction requires a `types.path` file:

so we are doing:

      services.opendkim = {
        enable = true;
        selector = "mail";
        keyPath = "/var/lib/dkim/keys/";
        domains = "csl:nix.lt";
        configFile = pkgs.writeText "opendkim.conf" ''
          UMask 0002
        '';
      };

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/mail/opendkim.nix#L16

the `UMask 0002` is the important line as it gives the socket 775 permissions and since we added:

    users.users.postfix.extraGroups = [ "opendkim" ];

# proper socket permissions 
after adding the `UMask 0002` to the configuration, we can access the unix domain socket in `/run/opendkim/opendkim.sock`:

    ls -lathr  /run/opendkim/opendkim.sock  
    srwxrwxr-x 1 opendkim opendkim 0 Jul  9 16:33 /run/opendkim/opendkim.sock

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27260
