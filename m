From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.feedgen: init at 0.5.1
Date: Tue, 08 Aug 2017 05:53:18 +0000
Message-ID: <28032.rc131826163@nixpkgs.nixlore.dev>
In-Reply-To: <28032.patch.2141086af834@nixpkgs.nixlore.dev>
References: <28032@nixpkgs.nixlore.dev> <28032.patch.2141086af834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28032#discussion_r131826163
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/feedgen/default.nix b/pkgs/development/python-modules/feedgen/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, buildPythonPackage, fetchurl, python, dateutil, lxml }:

You seem to be taking python as a function argument in spite of never using it in the expression. This won't affect evaluation (unless python goes missing), but is probably not desirable anyway :)
