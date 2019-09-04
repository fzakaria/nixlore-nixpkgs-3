From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] michabo: init at 0.1
Date: Wed, 04 Sep 2019 09:58:12 +0000
Message-ID: <63330.rc320674897@nixpkgs.nixlore.dev>
In-Reply-To: <63330.patch.0b1d671667cc@nixpkgs.nixlore.dev>
References: <63330@nixpkgs.nixlore.dev> <63330.patch.0b1d671667cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63330#discussion_r320674897
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/michabo/default.nix b/pkgs/applications/misc/michabo/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +, qmake
> +# qt
> +, qtbase
> +, qtwebsockets
> +}:
> +
> +let
> +  desktopFile = writeText "michabo.desktop" ''

@fgaz this slipped by me first time around. Any reason not to use `makeDesktopItem` here instead?
