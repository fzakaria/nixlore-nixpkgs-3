From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shortwave: init at 1.0.1
Date: Tue, 07 Apr 2020 02:43:29 +0000
Message-ID: <83163.rc404503568@nixpkgs.nixlore.dev>
In-Reply-To: <83163.patch.a74ecff70a39@nixpkgs.nixlore.dev>
References: <83163@nixpkgs.nixlore.dev> <83163.patch.a74ecff70a39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83163#discussion_r404503568
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/shortwave/default.nix b/pkgs/applications/audio/shortwave/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  # Don't use buildRustPackage phases, only use it for rust deps setup
> +  configurePhase = null;
> +  buildPhase = null;
> +  checkPhase = null;
> +  installPhase = null;
> +
> +  postPatch = ''
> +     patchShebangs build-aux/meson/postinstall.py

```suggestion
    patchShebangs build-aux/meson/postinstall.py
```
