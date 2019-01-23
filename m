From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RFC] add ability to merge structured configs
Date: Wed, 23 Jan 2019 19:23:38 +0000
Message-ID: <42838.rc250338125@nixpkgs.nixlore.dev>
In-Reply-To: <42838.patch.3bb7b3f02e88@nixpkgs.nixlore.dev>
References: <42838@nixpkgs.nixlore.dev> <42838.patch.3bb7b3f02e88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42838#discussion_r250338125
X-GitHub-Login: infinisil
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

What do you think of renaming `settings` -> `config` (there's a bunch of other such options in NixOS and the convention seems to be to use `config`), and `intermediateNixConfig` -> `configString` (This has nothing to do with Nix after all, and in a way every option in NixOS is intermediate anyways).

Also, I think `readOnly = true;` can be removed, it only restricts people, some might want to assign this themselves (and ignore the structured config).
