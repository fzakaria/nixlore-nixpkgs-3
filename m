From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jack module: init
Date: Fri, 24 May 2019 16:44:46 +0000
Message-ID: <57712.rc287437629@nixpkgs.nixlore.dev>
In-Reply-To: <57712.patch.ea82b7f98d2e@nixpkgs.nixlore.dev>
References: <57712@nixpkgs.nixlore.dev> <57712.patch.ea82b7f98d2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57712#discussion_r287437629
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/jack.nix b/nixos/modules/services/audio/jack.nix
> @@ -0,0 +1,275 @@
> [...]
> +  umaskNeeded = versionOlder cfg.jackd.package.version "1.9.12";
> +  bridgeNeeded = versionAtLeast cfg.jackd.package.version "1.9.12";
> +in {
> +  options = {
> +    services.jack = {
> +      jackd = {
> +        enable = mkEnableOption ''
> +          JACK Audio Connection Kit. You need to add yourself to "jackaudio" group

to *the* "jackaudio" group
