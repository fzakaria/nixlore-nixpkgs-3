From: "ChengCat" <ChengCat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx-libpinyin: fix data path
Date: Wed, 25 Apr 2018 13:22:20 +0000
Message-ID: <39472.rc184055704@nixpkgs.nixlore.dev>
In-Reply-To: <39472.rc183978787@nixpkgs.nixlore.dev>
References: <39472@nixpkgs.nixlore.dev> <39472.rc183978787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39472#discussion_r184055704
X-GitHub-Login: ChengCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx-engines/fcitx-libpinyin/datapath.patch b/pkgs/tools/inputmethods/fcitx-engines/fcitx-libpinyin/datapath.patch
> @@ -0,0 +1,16 @@
> +--- a/src/utils.cpp
> ++++ b/src/utils.cpp
> +@@ -9,12 +9,7 @@ char* FcitxLibPinyinGetSysPath(LIBPINYIN_LANGUAGE_TYPE type)
> + #ifdef LIBPINYIN_TOOLS_FOUND
> +     if (type == LPLT_Simplified) {
> + #endif
> +-        /* portable detect here */
> +-        if (getenv("FCITXDIR")) {

It's set to $out of fcitx-with-plugins: https://github.com/NixOS/nixpkgs/blob/ca8edb791e063c7c295adb542d90306d0b8f9835/pkgs/tools/inputmethods/fcitx/wrapper.nix#L12

We want FCITXDIR to point into libpinyin, which is currently not symlinked within fcitx-with-plugins (only fcitx-libpinyin is symlinked). Also, FCITXDIR doesn't accept multiple directories.
