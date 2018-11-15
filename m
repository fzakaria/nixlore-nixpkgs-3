From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 2.0.52 -> 2.1.6-beta1, fixes #46599, fixes #45726
Date: Thu, 15 Nov 2018 14:37:05 +0000
Message-ID: <50379.rc233865209@nixpkgs.nixlore.dev>
In-Reply-To: <50379.rc233863021@nixpkgs.nixlore.dev>
References: <50379@nixpkgs.nixlore.dev> <50379.rc233863021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50379#discussion_r233865209
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -22,14 +26,18 @@
> [...]
> +      qmake = qt5.qmake;
> +      qtbase = qt5.qtbase;
> +      qtsvg = qt5.qtsvg;
> +      qtwebkit = qt5.qtwebkit;
> +      qtwebengine = qt5.qtwebengine;
> +      qtwebsockets = qt5.qtwebsockets;
> +      qtconnectivity = qt5.qtconnectivity;
> +    };

Traceback (most recent call last):
  File "/nix/store/f4ad9cx0fil9qq6zvjk4x5bqsrzgvhmi-anki-2.1.5/bin/..anki-wrapped-wrapped", line 4, in <module>
    import aqt
  File "/nix/store/f4ad9cx0fil9qq6zvjk4x5bqsrzgvhmi-anki-2.1.5/lib/python3.6/site-packages/aqt/__init__.py", line 14, in <module>
    from aqt.qt import *
  File "/nix/store/f4ad9cx0fil9qq6zvjk4x5bqsrzgvhmi-anki-2.1.5/lib/python3.6/site-packages/aqt/qt.py", line 42, in <module>
    raise Exception("Anki only supports Qt 5.9.x at this time.")
Exception: Anki only supports Qt 5.9.x at this time.
