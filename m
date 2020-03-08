From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] creddump: init at 0.3
Date: Sun, 08 Mar 2020 08:28:19 +0000
Message-ID: <78483.rc389347279@nixpkgs.nixlore.dev>
In-Reply-To: <78483.rc383029858@nixpkgs.nixlore.dev>
References: <78483@nixpkgs.nixlore.dev> <78483.rc383029858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78483#discussion_r389347279
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/creddump/default.nix b/pkgs/tools/security/creddump/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, fetchFromGitHub, python27, python27Packages }:
> +
> +python27Packages.buildPythonApplication rec {
> +  pname = "creddump";
> +  version = "0.3";

Well it seems there are some differences between the two - moyix's version had an (real) update in 2017, while kali's version had a real change made only in 2012.. see https://github.com/moyix/creddump/commits/master and https://github.com/moyix/creddump/commits/master . I don't care much which you'll choose, but if you'll decide to rechange to the GitHub one, use `version = unstable-...`  as suggested.
