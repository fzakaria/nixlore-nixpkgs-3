From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.qscintilla: enable for python3
Date: Tue, 29 Jan 2019 22:05:01 +0000
Message-ID: <54834.rc252037345@nixpkgs.nixlore.dev>
In-Reply-To: <54834.patch.6c2bb2a3d067@nixpkgs.nixlore.dev>
References: <54834@nixpkgs.nixlore.dev> <54834.patch.6c2bb2a3d067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54834#discussion_r252037345
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qscintilla-qt5/default.nix b/pkgs/development/python-modules/qscintilla-qt5/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  preConfigure = ''
> +    mkdir -p $out
> +    lndir ${pyqt5} $out
> +    rm -rf "$out/nix-support"
> +    cd Python
> +    ${python.executable} ./configure.py \
> +      --pyqt=PyQt5 \
> +      --destdir=$out/lib/${python.libPrefix}/site-packages/PyQt5 \

python.sitePackages
