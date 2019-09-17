From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp-utilities: 4.17.1 -> 5.0.0
Date: Tue, 17 Sep 2019 17:31:28 +0000
Message-ID: <68276.rc325294720@nixpkgs.nixlore.dev>
In-Reply-To: <68276.patch.9f508e8ebaf2@nixpkgs.nixlore.dev>
References: <68276@nixpkgs.nixlore.dev> <68276.patch.9f508e8ebaf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68276#discussion_r325294720
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cpp-utilities/default.nix b/pkgs/development/libraries/cpp-utilities/default.nix
> @@ -1,14 +1,14 @@
> -{ stdenv, fetchFromGitHub, cmake, cppunit }:
> +{ gcc9Stdenv, fetchFromGitHub, cmake, cppunit }:

Can you instead override it in `all-packages.nix`

```
cpp-utilities = callPackage .../blahblah { 
  stdenv = gcc9Stdenv;
};
```
