From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update scrapy & dependencies
Date: Thu, 16 Feb 2017 16:12:31 +0000
Message-ID: <22593.rc101557832@nixpkgs.nixlore.dev>
In-Reply-To: <22593.patch.69363e961135@nixpkgs.nixlore.dev>
References: <22593@nixpkgs.nixlore.dev> <22593.patch.69363e961135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22593#discussion_r101557832
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scrapy/default.nix b/pkgs/development/python-modules/scrapy/default.nix
> @@ -0,0 +1,36 @@
> +{ self, buildPythonPackage, pkgs, lib }:

- never pass in `pkgs`
- python libraries are passed the individual python packages, not pythonPackages or self
