From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems: handle mips family properly
Date: Sun, 03 Nov 2019 16:26:35 +0000
Message-ID: <72727.rc341860228@nixpkgs.nixlore.dev>
In-Reply-To: <72727.patch.c98da738023e@nixpkgs.nixlore.dev>
References: <72727@nixpkgs.nixlore.dev> <72727.patch.c98da738023e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72727#discussion_r341860228
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -90,6 +91,10 @@ rec {
>            powerpcle = "ppc";
>            powerpc64 = "ppc64";
>            powerpc64le = "ppc64le";
> +          mips = "mips";

I think this is redundant - this attr set is just used to rewrite architectures when they are not the same in qemu. When they are the same, it is not necessary to include as the "or" clause covers this.
