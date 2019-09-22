From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lokinet: init at 0.8.1 // loki-mq: init at 1.2.2
Date: Sun, 22 Sep 2019 13:43:20 +0000
Message-ID: <69175.rc326901785@nixpkgs.nixlore.dev>
In-Reply-To: <69175.rc326878326@nixpkgs.nixlore.dev>
References: <69175@nixpkgs.nixlore.dev> <69175.rc326878326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69175#discussion_r326901785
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

@Chiiruno I can appreciate your frustration on receiving conflicting direction on the matter. There isn't an official consensus so you run into people pushing their opinion on you.

Specifically in this case I mention this to be problematic because `tmpfiles.d` will throw an error with the example you gave and the service won't be able to start. `tmpfiles.d` won't allow you to create a directory owned by `lokinet` inside a folder owned by `randomuser` as this is not considered safe.
