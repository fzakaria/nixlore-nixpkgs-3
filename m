From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: Add missing include path to pkg-config files
Date: Mon, 11 May 2020 23:27:03 +0000
Message-ID: <86317.rc423376108@nixpkgs.nixlore.dev>
In-Reply-To: <86317.patch.ee5975319b14@nixpkgs.nixlore.dev>
References: <86317@nixpkgs.nixlore.dev> <86317.patch.ee5975319b14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86317#discussion_r423376108
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.12/default.nix b/pkgs/development/libraries/qt-5/5.12/default.nix
> @@ -67,6 +67,7 @@ let
>          ./qtbase.patch.d/0010-qtbase-qtpluginpath.patch
>          ./qtbase.patch.d/0011-qtbase-assert.patch
>          ./qtbase.patch.d/0012-fix-header_module.patch
> +        ./qtbase.patch.d/0014-qtbase-pkg-config.patch

We really need to start writing comments.

```suggestion

        # Ensure -I${includedir} in Cflags in pkg-config files.
        # See https://github.com/NixOS/nixpkgs/issues/52457
        ./qtbase.patch.d/0014-qtbase-pkg-config.patch

```
