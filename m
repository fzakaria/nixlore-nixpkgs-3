From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sip: do not build tools for non-default sip module
Date: Mon, 31 Dec 2018 12:46:32 +0000
Message-ID: <52968.rc244581756@nixpkgs.nixlore.dev>
In-Reply-To: <52968.rc244483146@nixpkgs.nixlore.dev>
References: <52968@nixpkgs.nixlore.dev> <52968.rc244483146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52968#discussion_r244581756
X-GitHub-Login: orivej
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

No, it seems that the upstream envisions that there is one tool `sip` which generates multiple modules according to `sip -n module_name` parameter. This is why `sip`-the-tool is a native build input, and `pyqt5-sip`-module is a propagated build input.

After this PR `sip` ships both the tool and the module `sip` (as before), but `pyqt5-sip` ships only the module `PyQt5.sip`.
