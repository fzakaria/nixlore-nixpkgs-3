From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [WIP] autoPatchelfHook: search a valid interpreter, or fail
Date: Mon, 30 Sep 2019 01:23:36 +0000
Message-ID: <66620.rc329384161@nixpkgs.nixlore.dev>
In-Reply-To: <66620.patch.d2e0625d8727@nixpkgs.nixlore.dev>
References: <66620@nixpkgs.nixlore.dev> <66620.patch.d2e0625d8727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66620#discussion_r329384161
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/build-tools.nix b/pkgs/development/mobile/androidenv/build-tools.nix
> @@ -6,6 +6,8 @@ deployAndroidPackage {
>      lib.optional (os == "linux") [ pkgs.glibc pkgs.zlib pkgs.ncurses5 pkgs_i686.glibc pkgs_i686.zlib pkgs_i686.ncurses5 ];
>    patchInstructions = ''
>      ${lib.optionalString (os == "linux") ''
> +      rm -r $packageBaseDir/{i686,aarch64,mipsel,arm}-linux*

Cc: @svanderburg
