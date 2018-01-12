From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python: remove unneeded name attributes, remove rec, make afew an application
Date: Fri, 12 Jan 2018 00:38:21 +0000
Message-ID: <33758.rc161115038@nixpkgs.nixlore.dev>
In-Reply-To: <33758.patch.78e617fbb697@nixpkgs.nixlore.dev>
References: <33758@nixpkgs.nixlore.dev> <33758.patch.78e617fbb697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33758#discussion_r161115038
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/curtsies/default.nix b/pkgs/development/python-modules/curtsies/default.nix
> @@ -1,10 +1,12 @@
>  { stdenv, buildPythonPackage, fetchPypi, blessings, mock, nose, pyte, pytest, wcwidth }:
>  
> -buildPythonPackage rec {
> +let

Why the separate let block?
