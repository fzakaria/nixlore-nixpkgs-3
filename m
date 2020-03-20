From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] haskellPackages.hoggl: fix build
Date: Fri, 20 Mar 2020 19:12:00 +0000
Message-ID: <82984.rc395840850@nixpkgs.nixlore.dev>
In-Reply-To: <82984.patch.5c4baaf942eb@nixpkgs.nixlore.dev>
References: <82984@nixpkgs.nixlore.dev> <82984.patch.5c4baaf942eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82984#discussion_r395840850
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1485,4 +1485,13 @@ self: super: {
>      sha256 = "097wqn8hxsr50b9mhndg5pjim5jma2ym4ylpibakmmb5m98n17zp";
>    });
>  
> +  # hackage version does not support newer servant api
> +  hoggl = overrideSrc super.hoggl {
> +    src = pkgs.fetchFromGitHub {

Overriding `src` with a specific github revision is pretty ugly. The danger we face doing this is that we'll keep shipping the unofficial version even after a new release has been made on Hackage. It would be much better to (a) lobby upstream to release a new version or (b) apply a *patch* to the existing version so that the build will fail if a new version comes out that has that patch applied already. Then we'll notice that the patch can be dropped.
