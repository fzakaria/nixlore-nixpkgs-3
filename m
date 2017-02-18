From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] worker: Added version to name; removed = with pkgs;
Date: Sat, 18 Feb 2017 18:36:46 +0000
Message-ID: <22949.rc101899354@nixpkgs.nixlore.dev>
In-Reply-To: <22949.patch.f6e30775c479@nixpkgs.nixlore.dev>
References: <22949@nixpkgs.nixlore.dev> <22949.patch.f6e30775c479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22949#discussion_r101899354
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/worker/default.nix b/pkgs/applications/misc/worker/default.nix
> @@ -1,15 +1,15 @@
> -{pkgs, stdenv, xorg, fetchurl }:

Please pass `libX11` instead of the entire `xorg` package set; `callPackage` should be able to fill it in.
