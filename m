From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cypari2: init at 1.1.4
Date: Thu, 19 Apr 2018 17:19:24 +0000
Message-ID: <38782.rc182822410@nixpkgs.nixlore.dev>
In-Reply-To: <38782.patch.f5f4631e3f8d@nixpkgs.nixlore.dev>
References: <38782@nixpkgs.nixlore.dev> <38782.patch.f5f4631e3f8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38782#discussion_r182822410
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cypari2/default.nix b/pkgs/development/python-modules/cypari2/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0n0mp8qmvvzmfaawg39d3mkyzf65q2zkz7bnqyk4sfjbz4xwc6mb";
> +  };
> +
> +  # This differs slightly from the default python installPhase in that it pip-installs
> +  # "." instead of "*.whl".
> +  # That is because while the default install phase succeeds to build the package,
> +  # it fails to generate the file "auto_paridecl.pxd".

This is interesting... Could you try something like this instead of the installPhase (not sure if will work):

```
installFlags = "*.pxd";
```

That makes things a little simpler hopefully.
