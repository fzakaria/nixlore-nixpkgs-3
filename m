From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] horizon-eda: init at 1.1.1
Date: Fri, 27 Nov 2020 20:25:50 +0000
Message-ID: <86694.rc531777680@nixpkgs.nixlore.dev>
In-Reply-To: <86694.patch.50c7b7703530@nixpkgs.nixlore.dev>
References: <86694@nixpkgs.nixlore.dev> <86694.patch.50c7b7703530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86694#discussion_r531777680
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/horizon-eda/default.nix b/pkgs/applications/science/electronics/horizon-eda/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  installPhase = ''
> +    make install INSTALL=${coreutils}/bin/install DESTDIR=$out PREFIX=
> +  '';
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with lib; {

```suggestion
  meta = with stdenv.lib; {
```
