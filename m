From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] Improvements to libvirt
Date: Sun, 19 Apr 2020 15:50:05 +0000
Message-ID: <85562.rc410933582@nixpkgs.nixlore.dev>
In-Reply-To: <85562.patch.f057a2622216@nixpkgs.nixlore.dev>
References: <85562@nixpkgs.nixlore.dev> <85562.patch.f057a2622216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85562#discussion_r410933582
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libvirt/5.9.0.nix b/pkgs/development/python-modules/libvirt/5.9.0.nix
> @@ -1,11 +1,11 @@
> -{ stdenv, buildPythonPackage, fetchgit, pkgconfig, lxml, libvirt, nose }:
> +{ stdenv,python3Packages, fetchgit, pkgconfig, lxml, libvirt, nose }:
>  
> -buildPythonPackage rec {
> +python3Packages.buildPythonPackage rec {

Yeah, the whole purpose of keeping 5.* around is python 2 compatibility (e.g. nixops still uses python 2).
