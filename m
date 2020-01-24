From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aria2p: init at 0.7.0
Date: Fri, 24 Jan 2020 10:35:47 +0000
Message-ID: <77981.rc370568826@nixpkgs.nixlore.dev>
In-Reply-To: <77981.rc370563015@nixpkgs.nixlore.dev>
References: <77981@nixpkgs.nixlore.dev> <77981.rc370563015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77981#discussion_r370568826
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aria2p/default.nix b/pkgs/development/python-modules/aria2p/default.nix
> @@ -0,0 +1,43 @@
> +{ stdenv, buildPythonPackage, fetchFromGitHub, pythonOlder
> +, aria2, poetry, pytest, pytestcov, pytest_xdist, responses
> +, asciimatics, loguru, requests, setuptools, websocket_client
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "aria2p";
> +  version = "0.7.0";

Updated. This could use some documentation :) .
Also, considering that this builder is specific to poetry, I am surprised I still have to explicitly mention the poetry dependency (I tried removing it and it broke.)
