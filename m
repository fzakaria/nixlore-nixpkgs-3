From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_68: fix build on armv7l
Date: Sun, 16 Aug 2020 10:30:13 +0000
Message-ID: <86532.rc471095421@nixpkgs.nixlore.dev>
In-Reply-To: <86532.patch.13286a1bfb48@nixpkgs.nixlore.dev>
References: <86532@nixpkgs.nixlore.dev> <86532.patch.13286a1bfb48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86532#discussion_r471095421
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/spidermonkey/bug-1526653.patch b/pkgs/development/interpreters/spidermonkey/bug-1526653.patch
> @@ -0,0 +1,11 @@
> +--- firefox-68.4.2/js/src/wasm/WasmSignalHandlers.cpp.orig	2020-04-30 06:35:16.243047468 +0900
> ++++ firefox-68.4.2/js/src/wasm/WasmSignalHandlers.cpp	2020-04-30 06:35:44.110598805 +0900
> +@@ -243,7 +243,7 @@
> + // If you run into compile problems on a tier-3 platform, you can disable the
> + // emulation here.
> + 
> +-#if defined(__linux__) && defined(__arm__)
> ++#if 0

Could we not check for `__ANDROID__`? It would make it clearer what’s going on, and mean that if somebody (in theory) built this for Android they’d get the right thing.
