From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dazel: init at 0.0.36
Date: Sun, 17 Nov 2019 10:36:57 +0000
Message-ID: <65377.rc347129120@nixpkgs.nixlore.dev>
In-Reply-To: <65377.patch.5396b6281e2a@nixpkgs.nixlore.dev>
References: <65377@nixpkgs.nixlore.dev> <65377.patch.5396b6281e2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65377#discussion_r347129120
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/dazel/default.nix b/pkgs/development/tools/dazel/default.nix
> @@ -0,0 +1,19 @@
> +{ stdenv, buildPythonApplication, fetchPypi }:
> +buildPythonApplication rec {
> +  version = "0.0.36";

I can see 0.0.36 is the latest version in Pypi ( https://pypi.org/project/dazel/ ), but that is ~16 months behind the releases in Github: https://github.com/nadirizr/dazel/releases .

I don't think we should package outdated software, and instead should either work with upstream to update Pypi, or we should build from the Github repo itself.
