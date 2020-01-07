From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.crc32c: init at 2.0
Date: Tue, 07 Jan 2020 23:18:49 +0000
Message-ID: <77283.rc363998833@nixpkgs.nixlore.dev>
In-Reply-To: <77283.patch.ed05f171ba1b@nixpkgs.nixlore.dev>
References: <77283@nixpkgs.nixlore.dev> <77283.patch.ed05f171ba1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77283#discussion_r363998833
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crc32c/default.nix b/pkgs/development/python-modules/crc32c/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +    owner = "ICRAR";
> +    repo  = pname;
> +    rev   = "v${version}";
> +    sha256 = "15x1sj23n50qdjmi8mjq5wgf5jfn1yv78vjc59wplvl0s50w2dnk";
> +  };
> +
> +  meta = {
> +    inherit (src.meta) homepage;

although this follows the DRY principle, at least personally I would prefer a raw url in which i can copy and quickly view which project this is.
```suggestion
    homepage = "https://github.com/ICRAR/crc32c";
```
