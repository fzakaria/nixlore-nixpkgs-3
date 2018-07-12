From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: fix runtime qt environment
Date: Thu, 12 Jul 2018 20:50:38 +0000
Message-ID: <43426.rc202174740@nixpkgs.nixlore.dev>
In-Reply-To: <43426.patch.5dc1d746cf4b@nixpkgs.nixlore.dev>
References: <43426@nixpkgs.nixlore.dev> <43426.patch.5dc1d746cf4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43426#discussion_r202174740
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
> @@ -1,16 +1,18 @@
> -{ stdenv, fetchurl, system, makeWrapper, makeDesktopItem, autoPatchelfHook
> +{ stdenv, fetchurl, system, makeWrapper, makeDesktopItem, autoPatchelfHook, env

Where does this `env` comes from? Name is so generic that it is impossible to grep out what it is.
