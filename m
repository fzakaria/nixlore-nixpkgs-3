From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] matrix-appservice-irc: init at 0.12.0
Date: Wed, 26 Jun 2019 22:10:22 +0000
Message-ID: <62864.c506063726@nixpkgs.nixlore.dev>
In-Reply-To: <62864@nixpkgs.nixlore.dev>
References: <62864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62864#issuecomment-506063726
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a configuration snippet that might be useful for reviewers:

```nix
let
  ircSnapshot = builtins.fetchTarball {
    url = https://github.com/pacien/nixpkgs/archive/6e74d80d800d72cc0b90b4a42e96f67a44626003.tar.gz;
  };
  ircPkgs = import ircSnapshot { };

in {
  imports = [
    "${ircSnapshot}/nixos/modules/services/misc/matrix-appservice-irc.nix"
  ];

  nixpkgs.config.packageOverrides = super: {
    inherit (ircPkgs) matrix-appservice-irc;
  };

  services.matrix-synapse = {
    enable = true;
    app_service_config_files = [
      # generate and add appservice registration file
    ];
    # ...
  };

  services.matrix-appservice-irc = rec {
    enable = true;
    registrationFile = /etc/matrix-appservice-irc/registration.yaml;
    settings = {
      ident.enabled = false;
      homeserver = {
        url = "http://localhost:8008";
        domain = "domain.tld";
        media_url = "https://public.endpoint.domain.tld";
      };
      ircService.servers = {
        "irc.freenode.net" = {
          name = "Freenode";
          port = 6697;
          ssl = true;
          sslselfsign = false;
          sendConnectionMessages = true;
          botConfig.enabled = false;
          privateMessages = {
            enabled = true;
            federate = false;
          };
          dynamicChannels = {
            enabled = true;
            createAlias = true;
            published = false;
            joinRule = "invite";
            federate = false;
            aliasTemplate = "#_freenode_$CHANNEL";
          };
          membershipLists = {
            enabled = true;
            global = {
              ircToMatrix = { initial = true; incremental = true; };
              matrixToIrc = { initial = true; incremental = true; };
            };
          };
          matrixClients = {
            userTemplate = "@_freenode_$NICK";
            displayName = "$NICK";
          };
          ircClients = {
            nickTemplate = "$DISPLAY";
            allowNickChanges = true;
            maxClients = 30;
            idleTimeout = 172800;
            lineLimit = 10;
            userModes = "iR";
          };
        };
      };
    };
  };
}
```
