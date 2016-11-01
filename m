From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module system: type merging for enum, nullOr and listOf
Date: Tue, 01 Nov 2016 15:51:08 +0000
Message-ID: <18380.rc85957125@nixpkgs.nixlore.dev>
In-Reply-To: <18380.patch.10bc213de092@nixpkgs.nixlore.dev>
References: <18380@nixpkgs.nixlore.dev> <18380.patch.10bc213de092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18380#discussion_r85957125
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -231,12 +231,21 @@ rec {
> [...]
> +      let t  = res.type;
> +          t' = opt.options.type;
> +          mergedType = t.typeMerge t'.functor;
> +          typesMergeable = mergedType != null;
> +          typeSet = if (bothHave "type") && typesMergeable
> +                       then { type = mergedType; }
> +                       else {};
> +          sameType = t.name == t'.name;

nit: `sameType` is unused, remove it.
