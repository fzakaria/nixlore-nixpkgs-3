From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: 5.11.0 -> 5.11.1
Date: Mon, 25 Jun 2018 12:22:15 +0000
Message-ID: <42351.rc197775603@nixpkgs.nixlore.dev>
In-Reply-To: <42351@nixpkgs.nixlore.dev>
References: <42351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42351#discussion_r197775603
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtwebkit.nix b/pkgs/development/libraries/qt-5/modules/qtwebkit.nix
> @@ -23,15 +23,15 @@ let
>  in
>  qtModule {
>    name = "qtwebkit";
> -  qtInputs = [ qtbase qtdeclarative qtlocation qtsensors ] ++ optionals (lib.versionAtLeast qtbase.version "5.11.0") [ qtwebchannel ];
> +  qtInputs = [ qtbase qtdeclarative qtlocation qtsensors ] ++ optionals (lib.versionAtLeast qtbase.version "5.11.1") [ qtwebchannel ];

You don't need to modify these lines, it should still work, since 5.11.1 > 5.11.0.
