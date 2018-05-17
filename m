From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine: Enable on macOS
Date: Thu, 17 May 2018 23:36:27 +0000
Message-ID: <40641.rc189130589@nixpkgs.nixlore.dev>
In-Reply-To: <40641.rc189074552@nixpkgs.nixlore.dev>
References: <40641@nixpkgs.nixlore.dev> <40641.rc189074552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40641#discussion_r189130589
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/wine/base.nix b/pkgs/misc/emulators/wine/base.nix
> @@ -6,7 +6,8 @@
>    buildScript ? null, configureFlags ? ""
>  }:
>  
> -assert stdenv.cc.cc.isGNU or false;
> +assert stdenv.isLinux || stdenv.isDarwin;

platform.unix + platform.windows, or all or something.
