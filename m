From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Consolidate platform configurations (used for crossSystem)
Date: Wed, 24 May 2017 21:27:13 +0000
Message-ID: <26037.rc118369650@nixpkgs.nixlore.dev>
In-Reply-To: <26037.patch.20e756a0936f@nixpkgs.nixlore.dev>
References: <26037@nixpkgs.nixlore.dev> <26037.patch.20e756a0936f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26037#discussion_r118369650
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -255,6 +255,7 @@ rec {
>        arch = "armv6";
>        fpu = "vfp";
>        float = "hard";
> +      abi = "aapcs-linux";

I think it's better to drop this and make the `release-cross.nix` one match the one in `make-bootstrap-tools.nix` (unless it somehow breaks builds).
