From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add `python3Packages.ckcc-protocol` package, and list it as a dependency for `electrum`.
Date: Sun, 27 Oct 2019 16:01:30 +0000
Message-ID: <66516.rc339350355@nixpkgs.nixlore.dev>
In-Reply-To: <66516.patch.187c3c3bfe4b@nixpkgs.nixlore.dev>
References: <66516@nixpkgs.nixlore.dev> <66516.patch.187c3c3bfe4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66516#discussion_r339350355
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ckcc-protocol/default.nix b/pkgs/development/python-modules/ckcc-protocol/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    sha256 = "1mbs9l8qycy50j5lq6az7l5d8i40nb0vmlyhcyax298qp6c1r1gh";
> +  };
> +
> +  checkInputs = [
> +    pytest
> +  ];
> +
> +  disabled = ! pythonAtLeast "3.6";

i would also put this below version
```suggestion
  disabled = pythonOlder "3.6";
```
