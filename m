From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.zstd: init at 1.3.5.1
Date: Tue, 30 Oct 2018 13:44:57 +0000
Message-ID: <49339.rc229310596@nixpkgs.nixlore.dev>
In-Reply-To: <49339.patch.5983aef92915@nixpkgs.nixlore.dev>
References: <49339@nixpkgs.nixlore.dev> <49339.patch.5983aef92915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49339#discussion_r229310596
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zstd/default.nix b/pkgs/development/python-modules/zstd/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "1.3.5.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "sergey-dryabzhinsky";
> +    repo = "python-zstd";
> +    rev = "v${version}";
> +    sha256 = "0sy1ccqsh3bilzs7f6qkgqq9r734kgp8410vyv2x5vvzx3azp45d";
> +    fetchSubmodules = true;

We want to use the system zstd, so please don't fetch submodules.
