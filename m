From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxcnc: module init
Date: Sat, 13 Jun 2026 21:42:16 +0000
Message-ID: <513364.rc3408648364@nixpkgs.nixlore.dev>
In-Reply-To: <513364.patch.308052ec3dea@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev> <513364.patch.308052ec3dea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#discussion_r3408648364
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260613214216.DspLo2inlWMkr3ftJHT3wNtKf0rjBmbXnwweZdagND4@z>

> diff --git a/pkgs/development/python-modules/yapps/default.nix b/pkgs/development/python-modules/yapps/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = "yapps";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-v4LqxIt7pi3FAUs8ZkPJiJ9cUWn8Rx7+GLwS8OFOf8E=";
> +    fetchSubmodules = true;
> +  };
> +  pyproject = true;
> +  build-system = [ setuptools ];
> +

```suggestion

  # has no tests
  doCheck = false;
  
  pythonImportsCheck = [ "yapps" ];

```
