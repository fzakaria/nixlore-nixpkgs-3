From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] frescobaldi: 2.0.16 -> 3.0.0; fix build
Date: Fri, 30 Mar 2018 16:02:15 +0000
Message-ID: <38028.rc178318047@nixpkgs.nixlore.dev>
In-Reply-To: <38028.patch.8446cd9c3202@nixpkgs.nixlore.dev>
References: <38028@nixpkgs.nixlore.dev> <38028.patch.8446cd9c3202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38028#discussion_r178318047
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/poppler-qt5/default.nix b/pkgs/development/python-modules/poppler-qt5/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  setupPyBuildFlags = [
> +    "--pyqt-sip-dir ${pyqt5}/share/sip/PyQt5"
> +    "--qt-include-dir ${qtbase.dev}/include"
> +  ];
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +  propagatedBuildInputs = [ sip qtbase.dev pyqt5.dev poppler ];

Everything that's not a python package belongs into `buildInputs`.
