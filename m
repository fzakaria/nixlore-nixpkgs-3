From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lokinet: init at 0.8.1 // loki-mq: init at 1.2.2
Date: Sun, 22 Sep 2019 14:15:42 +0000
Message-ID: <69175.rc326903427@nixpkgs.nixlore.dev>
In-Reply-To: <69175.rc326878326@nixpkgs.nixlore.dev>
References: <69175@nixpkgs.nixlore.dev> <69175.rc326878326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69175#discussion_r326903427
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

If the program can run as a dedicated user then a `systemd` `system` service is the way to go, in my opinion. If not then you might want to look into `systemd` `user` service with something like `security.wrappers`... or ask someone who knows more than I do on this topic (hint: I don't know that much). :man_shrugging:
