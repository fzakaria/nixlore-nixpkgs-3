From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx-libpinyin: fix data path
Date: Wed, 25 Apr 2018 08:32:30 +0000
Message-ID: <39472.rc183978787@nixpkgs.nixlore.dev>
In-Reply-To: <39472.patch.19f6fe6e9c61@nixpkgs.nixlore.dev>
References: <39472@nixpkgs.nixlore.dev> <39472.patch.19f6fe6e9c61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39472#discussion_r183978787
X-GitHub-Login: Mic92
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

What is the current value of `FCITXDIR`?
