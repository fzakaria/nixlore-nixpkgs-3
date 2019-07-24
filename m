From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.rotate-backups: init at 6.0
Date: Wed, 24 Jul 2019 19:00:10 +0000
Message-ID: <64989.rc306972037@nixpkgs.nixlore.dev>
In-Reply-To: <64989.patch.1de0c3275a96@nixpkgs.nixlore.dev>
References: <64989@nixpkgs.nixlore.dev> <64989.patch.1de0c3275a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64989#discussion_r306972037
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coloredlogs/default.nix b/pkgs/development/python-modules/coloredlogs/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  # patch by risicle
> +  patches = lib.optional (stdenv.isDarwin && isPy3k) (fetchpatch {
> +    name = "darwin-py3-capture-fix.patch";
> +    url = "https://github.com/xolox/python-coloredlogs/pull/74.patch";
> +    sha256 = "0pk7k94iz0gdripw623vzdl4hd83vwhsfzshl8pbvh1n6swi0xx9";
> +  });
> +
> +  # can't get test to function

I think this could be removed
```suggestion
```
