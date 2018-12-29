From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sip: do not build tools for non-default sip module
Date: Sat, 29 Dec 2018 12:03:06 +0000
Message-ID: <52968.rc244483146@nixpkgs.nixlore.dev>
In-Reply-To: <52968.patch.943343650653@nixpkgs.nixlore.dev>
References: <52968@nixpkgs.nixlore.dev> <52968.patch.943343650653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52968#discussion_r244483146
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/5.x.nix b/pkgs/development/python-modules/pyqt/5.x.nix
> @@ -32,9 +32,9 @@ in buildPythonPackage {
>  
>    outputs = [ "out" "dev" ];
>  
> -  nativeBuildInputs = [ pkgconfig qmake lndir ];
> +  nativeBuildInputs = [ pkgconfig qmake lndir sip ];

Should this be pyqt5-sip?
