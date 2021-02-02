From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/utils: Add `fileSystems.<name>.depends` option and generalise fsBefore (fixes #86955)
Date: Tue, 02 Feb 2021 13:52:11 +0000
Message-ID: <86967.rc568616426@nixpkgs.nixlore.dev>
In-Reply-To: <86967.patch.b07602a604d6@nixpkgs.nixlore.dev>
References: <86967@nixpkgs.nixlore.dev> <86967.patch.b07602a604d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86967#discussion_r568616426
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -56,6 +56,16 @@ let
> [...]
> +      depends = mkOption {
> +        default = [ ];
> +        example = [ "/persist" ];
> +        type = types.listOf nonEmptyStr;
> +        description = ''
> +          List of paths that must be mounted before this one. Note that you do
> +          not need to add the value of .device or .mountPoint to this list.
> +        '';

I suggest we explicitly require these options to be be `mountPoint`s since otherwise this suggests these will only be mounted once the specified paths exist.
See https://github.com/dotlambda/nixpkgs/commit/3011add48f72f6e069588b3fc6dd2ca9e47dfd20.
