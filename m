From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antfs-cli and openant: init at unstable-2017-02-11
Date: Sun, 12 Feb 2017 20:34:41 +0000
Message-ID: <22713.rc100703574@nixpkgs.nixlore.dev>
In-Reply-To: <22713.patch.59d2eeff841f@nixpkgs.nixlore.dev>
References: <22713@nixpkgs.nixlore.dev> <22713.patch.59d2eeff841f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22713#discussion_r100703574
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -169,6 +169,26 @@ in {
>      };
>    };
>  
> +  antfs-cli = buildPythonApplication rec {
> +    name = "antfs-cli-${version}";
> +    version = "git-2017-02-11";

Since the version field is not actually used anywhere in the expression you can inline it into the name field. Note, however, that this will not be interpreted as you might expect. Nix will parse name as `antfs-cli-git` and the version to `2017-02-11`. This is because it starts the version at the first hyphen followed by a digit:
```
nix-repl> builtins.parseDrvName "antfs-cli-git-2017-02-11"
{ name = "antfs-cli-git"; version = "2017-02-11"; }
```

Also as per the [naming guidelines](https://nixos.org/nixpkgs/manual/#sec-package-naming) it should be `name = "antfs-cli-unstable-2017-02-11";`.

This comment also applies for the openant package below.
