From: "ilpianista" <ilpianista@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: Add qtnetworkauth submodule
Date: Sun, 27 Aug 2017 16:26:24 +0000
Message-ID: <28480.rc135415542@nixpkgs.nixlore.dev>
In-Reply-To: <28480.rc135414820@nixpkgs.nixlore.dev>
References: <28480@nixpkgs.nixlore.dev> <28480.rc135414820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28480#discussion_r135415542
X-GitHub-Login: ilpianista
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

@ttuegel It doesn't produce any QML output. Fixed, thanks!
