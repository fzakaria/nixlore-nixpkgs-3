From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt-box-editor: init at unstable-2019-07-12
Date: Sun, 14 Jul 2019 02:51:49 +0000
Message-ID: <64677.rc303225736@nixpkgs.nixlore.dev>
In-Reply-To: <64677.rc303223118@nixpkgs.nixlore.dev>
References: <64677@nixpkgs.nixlore.dev> <64677.rc303223118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64677#discussion_r303225736
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qt-box-editor/default.nix b/pkgs/applications/misc/qt-box-editor/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  buildInputs = [ qtbase qtsvg leptonica tesseract ];
> +
> +  nativeBuildInputs = [ qmake ];
> +
> +  preConfigure = ''
> +    printf "INSTALLS += target\ntarget.path = $out/bin" >>  qt-box-editor.pro

Here is a PR in qt-box-editor to fix the issue. I have tested that on the next release it will working without the postConfigure step. https://github.com/zdenop/qt-box-editor/pull/78
