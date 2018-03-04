From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riot-web: make package configurable
Date: Sun, 04 Mar 2018 13:51:06 +0000
Message-ID: <36265.rc172049320@nixpkgs.nixlore.dev>
In-Reply-To: <36265.rc172048465@nixpkgs.nixlore.dev>
References: <36265@nixpkgs.nixlore.dev> <36265.rc172048465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36265#discussion_r172049320
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/riot/riot-web.nix b/pkgs/applications/networking/instant-messengers/riot/riot-web.nix
> @@ -1,5 +1,6 @@
> -{ stdenv, fetchurl, fetchpatch }:
> +{ lib, stdenv, fetchurl, fetchpatch, writeText, config ? null }:

I guess you meant renaming from `config` to `conf`? Anyway you're right, I didn't think about the possibility of name conflict, changes applied, thank you :)
