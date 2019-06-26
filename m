From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-discord: init at 0.5.2
Date: Wed, 26 Jun 2019 22:06:11 +0000
Message-ID: <62744.c506062649@nixpkgs.nixlore.dev>
In-Reply-To: <62744@nixpkgs.nixlore.dev>
References: <62744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62744#issuecomment-506062649
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a configuration snippet that might be useful for reviewers:

```nix
let
  discordSnapshot = builtins.fetchTarball {
    url = https://github.com/pacien/nixpkgs/archive/35d6ee8bf5f2197729bbc35509ffa9bf40b32103.tar.gz;
  };
  discordPkgs = import discordSnapshot { };

in {
  imports = [
    "${discordSnapshot}/nixos/modules/services/misc/matrix-appservice-discord.nix"
  ];

  nixpkgs.config.packageOverrides = super: {
    inherit (discordPkgs) matrix-appservice-discord;
  };

  services.matrix-synapse = {
    enable = true;
    app_service_config_files = [
      # The registration file is automatically generated after starting the appservice for the first time.
      # cp /var/lib/matrix-appservice-discord/discord-registration.yaml /var/lib/matrix-synapse/
      # chown matrix-synapse:matrix-synapse /var/lib/matrix-synapse/discord-registration.yaml
      "/var/lib/matrix-synapse/discord-registration.yaml"
    ];
    # ...
  };

  services.matrix-appservice-discord = {
    enable = true;
    environmentFile = /etc/keyring/matrix-appservice-discord/tokens.env;
    settings = {
      bridge = {
        domain = "test.tld";
        homeserverUrl = "https://public.endpoint.test.tld";
      };
    };
  };
}
```
