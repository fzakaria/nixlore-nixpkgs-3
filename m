From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyqt5: fix sip dependency
Date: Fri, 21 Dec 2018 10:43:42 +0000
Message-ID: <52613.rc243547856@nixpkgs.nixlore.dev>
In-Reply-To: <52613.rc243546619@nixpkgs.nixlore.dev>
References: <52613@nixpkgs.nixlore.dev> <52613.rc243546619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52613#discussion_r243547856
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/5.x.nix b/pkgs/development/python-modules/pyqt/5.x.nix
> @@ -65,6 +65,8 @@ in buildPythonPackage {
>    '';
>  
>    postInstall = ''
> +    ln -s ${sip}/${python.sitePackages}/sip.pyi $out/${python.sitePackages}/PyQt5
> +    ln -s ${sip}/${python.sitePackages}/sip.so $out/${python.sitePackages}/PyQt5

done :+1:
