From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RFC] add ability to merge structured configs
Date: Wed, 23 Jan 2019 19:25:12 +0000
Message-ID: <42838.rc250338725@nixpkgs.nixlore.dev>
In-Reply-To: <42838.patch.7aacbdb8986f@nixpkgs.nixlore.dev>
References: <42838@nixpkgs.nixlore.dev> <42838.patch.7aacbdb8986f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42838#discussion_r250338725
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -12,25 +12,19 @@
> [...]
> +  with import ../../../../lib/kernel.nix { inherit (stdenv) lib; };
>  
>  let
> +  # Common patterns/legacy
> +  when = cond: opt: if cond then opt else null;
> +  whenAtLeast = ver: mkIf (versionAtLeast version ver);
> +  whenOlder   = ver: mkIf (versionOlder version ver);
> +  whenBetween = verLow: verHigh: mkIf (versionAtLeast version verLow && versionOlder version verHigh);

I think it's worth making a comment above to note that the range is (inclusive, exclusive)
