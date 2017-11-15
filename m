From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gixy: init at 0.1.8
Date: Wed, 15 Nov 2017 20:15:26 +0000
Message-ID: <31574.rc151239931@nixpkgs.nixlore.dev>
In-Reply-To: <31574.patch.489fd5a7ce5d@nixpkgs.nixlore.dev>
References: <31574@nixpkgs.nixlore.dev> <31574.patch.489fd5a7ce5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31574#discussion_r151239931
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/gixy/default.nix b/pkgs/tools/admin/gixy/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +              pythonPackages);
> +in
> +pyPkgs.buildPythonApplication rec {
> +  name = "gixy-${version}";
> +  version = "0.1.8";
> +
> +  # package is only compatible with python 2.7 and 3.5+
> +  disabled = !(lib.versionAtLeast python.pythonVersion "3.5"

pythonOlder or pythonNewer
