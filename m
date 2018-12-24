From: "PsyanticY" <PsyanticY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pipreqs: init at 0.4.9 | pythonPackage.yarg: init at 0.1.9
Date: Mon, 24 Dec 2018 23:36:19 +0000
Message-ID: <52647.rc243862032@nixpkgs.nixlore.dev>
In-Reply-To: <52647.rc243731911@nixpkgs.nixlore.dev>
References: <52647@nixpkgs.nixlore.dev> <52647.rc243731911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52647#discussion_r243862032
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pipreqs/default.nix b/pkgs/tools/misc/pipreqs/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, pythonPackages }:

Yeah but seems when packaging using `python3Packages`. the binary fails for python code written in python2 (tested the binary on,`nixops` ). it fails when it find things like `print "blabla"`.
