From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RFC] add ability to merge structured configs
Date: Thu, 24 Jan 2019 06:02:07 +0000
Message-ID: <42838.rc250475498@nixpkgs.nixlore.dev>
In-Reply-To: <42838.rc250338125@nixpkgs.nixlore.dev>
References: <42838@nixpkgs.nixlore.dev> <42838.rc250338125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42838#discussion_r250475498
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

> This has nothing to do with Nix after all

Yet the format is a nix one, only understood by the nix perl script. Yet this might be unnecessary precise and configString is ok too. 
Regarding the readOnly parameter, even if I change it, users won't be able to set intermediateNixConfig as this PR does not expose the module. It's just used internally to convert a structured set into intermediateNixConfig.
Thus right now the PR should not break users setup. The old `extraConfig` will keep working and if they wish, they can use the new `structuredExtraConfig. I agree with your vision but I think it's best kept for a future PR, let's keep this one small.
