From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.{qtwebengine, qtwebkit}: fix -Wno-class-memaccess warning for clang
Date: Sun, 06 Oct 2019 23:49:57 +0000
Message-ID: <70544.rc331817402@nixpkgs.nixlore.dev>
In-Reply-To: <70544.rc331817327@nixpkgs.nixlore.dev>
References: <70544@nixpkgs.nixlore.dev> <70544.rc331817327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70544#discussion_r331817402
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtwebkit.nix b/pkgs/development/libraries/qt-5/modules/qtwebkit.nix
> @@ -54,9 +54,9 @@ qtModule {
>      [
>        # with gcc7 this warning blows the log over Hydra's limit
>        "-Wno-expansion-to-defined"

No, this one is actually supported in clang: https://clang.llvm.org/docs/DiagnosticsReference.html#wexpansion-to-defined
