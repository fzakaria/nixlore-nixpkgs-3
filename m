From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.block-io: init at 1.1.8
Date: Tue, 11 Sep 2018 13:01:08 +0000
Message-ID: <42619.rc216659235@nixpkgs.nixlore.dev>
In-Reply-To: <42619.rc216651629@nixpkgs.nixlore.dev>
References: <42619@nixpkgs.nixlore.dev> <42619.rc216651629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42619#discussion_r216659235
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/block-io/default.nix b/pkgs/development/python-modules/block-io/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "block-io";
> +  version = "1.1.8";
> +
> +  src = fetchFromGitHub {
> +    owner  = "BlockIo";
> +    repo   = "block_io-python";
> +    rev    = "7d532edcfbcc85da68782d4ec0c7767a0008183f";

You are right, I fetched from GitHub so I could apply my patch but now that it's included in the latest version I can use `fetchPypi` again.
