From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lokinet: init at 0.8.1 // loki-mq: init at 1.2.2
Date: Sun, 22 Sep 2019 14:00:34 +0000
Message-ID: <69175.rc326902765@nixpkgs.nixlore.dev>
In-Reply-To: <69175.rc326878326@nixpkgs.nixlore.dev>
References: <69175@nixpkgs.nixlore.dev> <69175.rc326878326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69175#discussion_r326902765
X-GitHub-Login: aanderse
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

This is a bit of a problem with `systemd` uptake in NixOS I've realized. Fundamentally `systemd` differentiates between `system` and `user` services. Some of our modules were written to not respect this difference, and the prevalence of `home-manager` and it's great modules has made the problem go relatively unnoticed. For example, our `mpd` module is broken in that people run it as a regular user account (it doesn't even work otherwise) but this is a problem because the module runs it as a `systemd` system service instead of a `user` service. Wow I guess I went on a bit of a rant there... :smile:

To tie this back into your PR: if you want the data directory inside your home directory are you sure this is a `systemd` `system` service and not a `user` service?
