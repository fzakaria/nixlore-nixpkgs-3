From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Module system improvements for NixOS as a submodule
Date: Tue, 17 Dec 2019 11:26:47 +0000
Message-ID: <75031.rc358738804@nixpkgs.nixlore.dev>
In-Reply-To: <75031.patch.5414b4018bf1@nixpkgs.nixlore.dev>
References: <75031@nixpkgs.nixlore.dev> <75031.patch.5414b4018bf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75031#discussion_r358738804
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -293,16 +282,19 @@ rec {
>               current option declaration as the file use for the submodule.  If the
>               submodule defines any filename, then we ignore the enclosing option file. */
>            options' = toList opt.options.options;
> +
> +          packSubmodule = file: m:

maybe inline? I get little speedup after inlining this.
