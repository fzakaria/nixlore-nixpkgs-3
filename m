From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] convos: init at 4.22
Date: Thu, 11 Jun 2020 11:06:52 +0000
Message-ID: <88940.rc438708243@nixpkgs.nixlore.dev>
In-Reply-To: <88940.patch.042a2d8bafe4@nixpkgs.nixlore.dev>
References: <88940@nixpkgs.nixlore.dev> <88940.patch.042a2d8bafe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88940#discussion_r438708243
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/convos.nix b/nixos/modules/services/web-apps/convos.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +let
> +  cfg = config.services.convos;
> +in
> +{
> +  options.services.convos = {
> +    enable = mkEnableOption "Convos";
> +    package = mkOption {

It doesn't seem like there would ever be a practical case to override the default here, so I would recommend dropping it.
