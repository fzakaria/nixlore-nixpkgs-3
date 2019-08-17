From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.gtimelog: 0.9.1 -> unstable-2020-05-16
Date: Sat, 17 Aug 2019 10:40:28 +0000
Message-ID: <66332.rc314942908@nixpkgs.nixlore.dev>
In-Reply-To: <66332.patch.b2d0d5441931@nixpkgs.nixlore.dev>
References: <66332@nixpkgs.nixlore.dev> <66332.patch.b2d0d5441931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66332#discussion_r314942908
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gtimelog/default.nix b/pkgs/development/python-modules/gtimelog/default.nix
> @@ -1,43 +1,58 @@
> [...]
> -  propagatedBuildInputs = [ pkgs.gobject-introspection pygobject3 pkgs.makeWrapper pkgs.gtk3 ];
> +  propagatedBuildInputs = [
> +    pygobject3 freezegun mock
> +  ];
>  
>    checkPhase = ''
> -    substituteInPlace runtests --replace "/usr/bin/env python" "${python}/bin/${python.executable}"
> +    substituteInPlace runtests --replace "/usr/bin/env python3" "${python}/bin/python"

${python.interpreter}
