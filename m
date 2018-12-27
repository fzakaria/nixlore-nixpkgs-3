From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sip: make sip-module name overridable
Date: Thu, 27 Dec 2018 03:32:26 +0000
Message-ID: <52956.rc244077129@nixpkgs.nixlore.dev>
In-Reply-To: <52956.patch.4ec84c297cb0@nixpkgs.nixlore.dev>
References: <52956@nixpkgs.nixlore.dev> <52956.patch.4ec84c297cb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52956#discussion_r244077129
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/5.x.nix b/pkgs/development/python-modules/pyqt/5.x.nix
> @@ -65,7 +67,7 @@ in buildPythonPackage {
>    '';
>  
>    postInstall = ''
> -    ln -s ${sip}/${python.sitePackages}/PyQt5/* $out/${python.sitePackages}/PyQt5
> +    ln -s ${sip}/${python.sitePackages}/PyQt5/sip.* $out/${python.sitePackages}/PyQt5/

This change is based on the contents of the package at https://pypi.org/project/PyQt5-sip/ : it has only `PyQt5/sip.so` (and metadata files).
