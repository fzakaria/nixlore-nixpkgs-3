From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qgis: 3.8.0 -> 3.8.3
Date: Fri, 13 Sep 2019 20:52:32 +0000
Message-ID: <68375.rc324364302@nixpkgs.nixlore.dev>
In-Reply-To: <68375.rc324171523@nixpkgs.nixlore.dev>
References: <68375@nixpkgs.nixlore.dev> <68375.rc324171523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68375#discussion_r324364302
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qscintilla-qt5/default.nix b/pkgs/development/python-modules/qscintilla-qt5/default.nix
> @@ -15,6 +15,10 @@ buildPythonPackage {
>    buildInputs = [ qscintilla ];
>    propagatedBuildInputs = [ pyqt5 ];
>  
> +  postPatch = ''
> +    sed -e "s#target_config.py_module_dir#'$out/${python.sitePackages}'#" -i Python/configure.py

Updated. Thanks.
