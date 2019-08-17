From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Androidenv fixes
Date: Sat, 17 Aug 2019 16:43:30 +0000
Message-ID: <66747.rc314952752@nixpkgs.nixlore.dev>
In-Reply-To: <66747.rc314952140@nixpkgs.nixlore.dev>
References: <66747@nixpkgs.nixlore.dev> <66747.rc314952140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66747#discussion_r314952752
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/emulate-app.nix b/pkgs/development/mobile/androidenv/emulate-app.nix
> @@ -1,24 +1,21 @@
>  { composeAndroidPackages, stdenv }:
>  { name, app ? null
> -, platformVersion ? "16", abiVersion ? "armeabi-v7a", systemImageType ? "default", useGoogleAPIs ? false

No, it's unused. The original author forgot to pass it to `composeAndroidPackages`.
