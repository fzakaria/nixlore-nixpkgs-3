From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: migrate `fetchgit`-constructed FODs using `fetchTags` or `deepClone` from `postFetch` to `postCheckout` and don't leave `.git`
Date: Mon, 14 Dec 2026 15:24:32 +0000
Message-ID: <598551.rc4915381210@nixpkgs.nixlore.dev>
In-Reply-To: <598551.rc4914371217@nixpkgs.nixlore.dev>
References: <598551@nixpkgs.nixlore.dev> <598551.rc4914371217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598551#discussion_r4915381210
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vk/vkd3d-proton/sources.nix b/pkgs/by-name/vk/vkd3d-proton/sources.nix
> @@ -17,21 +17,18 @@
> [...]
> -          # - Remove `.git` afterwards.
> -          #
> +          # Place these Git commands inside postCheckout and don't leave `.git`.
>            deepClone = true;
> -          postFetch = ''
> -            cd $out
> +          fetchTags = true;
> +          leaveDotGit = false;

> Does `leaveDotGit` affects only the main module or also the submodules of a `deepClone`?

It affects both the main module and the submodules.
When `leaveDotGit == false`, the `.git` directory of the main module and the `.git` Git-link file of each submodules will be deleted from the FOD output.
