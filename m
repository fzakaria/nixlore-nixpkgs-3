From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lokinet: init at 0.8.1 // loki-mq: init at 1.2.2
Date: Sun, 22 Sep 2019 14:03:25 +0000
Message-ID: <69175.rc326902881@nixpkgs.nixlore.dev>
In-Reply-To: <69175.rc326878326@nixpkgs.nixlore.dev>
References: <69175@nixpkgs.nixlore.dev> <69175.rc326878326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69175#discussion_r326902881
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/lokinet.nix b/nixos/modules/services/networking/lokinet.nix
> @@ -0,0 +1,219 @@
> [...]
> +      enabled=true
> +    '' + cfg.extraConfig;
> +  };
> +in with lib; {
> +  options.services.lokinet = {
> +    enable = mkEnableOption "lokinet";
> +
> +    dataDir = mkOption {

Originally, this program is meant to be ran as the user with libcap permissions, so I wanted to at least give people the choice of where they want to put the directory.
AFAIK, it'll work either way, but I'm all about giving choices.
