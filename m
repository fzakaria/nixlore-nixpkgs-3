From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: Add qtnetworkauth submodule
Date: Sun, 27 Aug 2017 15:46:02 +0000
Message-ID: <28480.rc135414820@nixpkgs.nixlore.dev>
In-Reply-To: <28480.patch.ab1075c0d5df@nixpkgs.nixlore.dev>
References: <28480@nixpkgs.nixlore.dev> <28480.patch.ab1075c0d5df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28480#discussion_r135414820
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.9/qtnetworkauth.nix b/pkgs/development/libraries/qt-5/5.9/qtnetworkauth.nix
> @@ -0,0 +1,10 @@
> +{ qtSubmodule, qtbase }:
> +
> +qtSubmodule {
> +  name = "qtnetworkauth";
> +  qtInputs = [ qtbase ];
> +  outputs = [ "out" "dev" "bin" ];

@ilpianista As is, the build does not produce any QML outputs. If that is correct, please remove the `bin` output and the `postInstall` hook below. If the build *should* produce QML outputs, add `qtdeclarative` to the `qtInputs`.
