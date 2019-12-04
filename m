From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.testing-postgresql: init at unstable-2017-10-31
Date: Wed, 04 Dec 2019 11:12:09 +0000
Message-ID: <74716.rc353682637@nixpkgs.nixlore.dev>
In-Reply-To: <74716.rc352262405@nixpkgs.nixlore.dev>
References: <74716@nixpkgs.nixlore.dev> <74716.rc352262405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74716#discussion_r353682637
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scramp/default.nix b/pkgs/development/python-modules/scramp/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, buildPythonPackage, fetchFromGitHub, pytest }:
> +
> +buildPythonPackage rec {
> +  pname = "scramp";
> +  version = "1.1.0";

I added: `disabled = !(pythonAtLeast "3.5");`
