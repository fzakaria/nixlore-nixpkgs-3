From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_mercurial:_4.9.1_->_5.2.1_+_python3_?= =?utf-8?q?=F0=9F=9A=80?=
Date: Sun, 22 Dec 2019 09:28:21 +0000
Message-ID: <76126.rc360693236@nixpkgs.nixlore.dev>
In-Reply-To: <76126.patch.7063f6f29ac3@nixpkgs.nixlore.dev>
References: <76126@nixpkgs.nixlore.dev> <76126.patch.7063f6f29ac3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76126#discussion_r360693236
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/tortoisehg/default.nix b/pkgs/applications/version-management/tortoisehg/default.nix
> @@ -1,51 +1,46 @@
> [...]
> +    nativeBuildInputs = [ qt5.wrapQtAppsHook ];
>  
>      doCheck = false; # tests fail with "thg: cannot connect to X server"
>      dontStrip = true;
>      buildPhase = "";
>      installPhase = ''
> -      ${python2Packages.python.executable} setup.py install --prefix=$out
> +      ${python3Packages.python.executable} setup.py install --prefix=$out

Is it still not possible to build a wheel?
