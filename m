From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openjdk: 12.0.2 -> 13.0.2
Date: Sat, 12 Oct 2019 02:42:12 +0000
Message-ID: <70983.rc334216908@nixpkgs.nixlore.dev>
In-Reply-To: <70983.rc334216156@nixpkgs.nixlore.dev>
References: <70983@nixpkgs.nixlore.dev> <70983.rc334216156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70983#discussion_r334216908
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8040,21 +8040,28 @@ in
>      else
>        openjdk11.override { headless = true; };
>  
> +  /* boot jdk needed for 13 */
> +  openjdk13bootjdk = callPackage ../development/compilers/openjdk/12.nix {

I don't really like keeping OpenJDK 12 just for bootstrapping. AdoptOpenJDK provides OpenJDK 13 builds now, so I would rather we use those when possible to be consistent. The problem is that they don't provide i686 builds, but we should probably handle that using our own bootstrap tarball like we do for other OpenJDK versions. See #38097 for the last time this was done.

I'm willing to help with this, but I don't have the ability to upload bootstrap tarballs to `tarballs.nixos.org`.
