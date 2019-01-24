From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RFC] add ability to merge structured configs
Date: Thu, 24 Jan 2019 06:12:19 +0000
Message-ID: <42838.rc250477102@nixpkgs.nixlore.dev>
In-Reply-To: <42838.rc250338125@nixpkgs.nixlore.dev>
References: <42838@nixpkgs.nixlore.dev> <42838.rc250338125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42838#discussion_r250477102
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel_config.nix b/nixos/modules/system/boot/kernel_config.nix
> @@ -0,0 +1,137 @@
> [...]
> +
> +in
> +{
> +
> +  options = {
> +
> +    intermediateNixConfig = mkOption {
> +      readOnly = true;

renaming `settings` to `config` breaks something here and it also makes the reading a bit harder with things like `config.config` . I would prefer to name it `config` too but as this is not exposed to users yet (they will pass their config via `structuredExtraConfig`), it can be renamed later without breaking.
