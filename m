From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add/Update python packages
Date: Fri, 19 Jul 2019 09:08:47 +0000
Message-ID: <64962.rc305267818@nixpkgs.nixlore.dev>
In-Reply-To: <64962.rc305223698@nixpkgs.nixlore.dev>
References: <64962@nixpkgs.nixlore.dev> <64962.rc305223698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64962#discussion_r305267818
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/h3/default.nix b/pkgs/development/python-modules/h3/default.nix
> @@ -0,0 +1,43 @@
> +{ stdenv
> +, buildPythonPackage
> +, cmake
> +, fetchPypi
> +, pkgs

Passing `h3` down to this package causes an infinite loop. It needs access to the top-level `h3`, and it's getting itself back leading to an infinite loop. Not sure how to access top-level packages without accessing it through pkgs, unless you pass it to `callPackage` args, maybe?
