From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/utils: Add `fileSystems.<name>.depends` option and generalise fsBefore (fixes #86955)
Date: Tue, 02 Feb 2021 17:02:43 +0000
Message-ID: <86967.rc568771126@nixpkgs.nixlore.dev>
In-Reply-To: <86967.rc568616426@nixpkgs.nixlore.dev>
References: <86967@nixpkgs.nixlore.dev> <86967.rc568616426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86967#discussion_r568771126
X-GitHub-Login: roedals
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

I'm not sure we actually want that though. This way you can just specify every path that is needed to mount a filesystem and have NixOS order your mounts automatically, regardless of whether any of them are actually needed.

One case where this might actually matter is if a mount's `depends` contains a path that may or may not need mounting depending on some configuration option.
