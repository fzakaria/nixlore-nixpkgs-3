From: "tkerber" <tkerber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astroid: 0.10.2 -> 0.11.1
Date: Fri, 18 May 2018 13:55:48 +0000
Message-ID: <40720.rc189276371@nixpkgs.nixlore.dev>
In-Reply-To: <40720.rc189271621@nixpkgs.nixlore.dev>
References: <40720@nixpkgs.nixlore.dev> <40720.rc189271621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40720#discussion_r189276371
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/astroid/default.nix b/pkgs/applications/networking/mailreaders/astroid/default.nix
> @@ -1,24 +1,22 @@
> -{ stdenv, fetchFromGitHub, scons, pkgconfig, gnome3, gmime3, webkitgtk24x-gtk3
> -, libsass, notmuch, boost, wrapGAppsHook }:
> +{ stdenv, fetchFromGitHub, cmake, pkgconfig, gnome3, gmime3, webkitgtk24x-gtk3

This is an [ongoing upstream issue](https://github.com/astroidmail/astroid/issues/49), and as of yet hasn't been fixed. WebKit-GTK 2.4.11 and 2.20 have an incompatible API, so it is non-trivial to fix.
