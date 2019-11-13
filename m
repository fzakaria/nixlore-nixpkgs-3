From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cooldict: init at unstable-2019-10-29
Date: Wed, 13 Nov 2019 22:16:08 +0000
Message-ID: <68428.rc346032150@nixpkgs.nixlore.dev>
In-Reply-To: <68428.patch.e4b89d6a4166@nixpkgs.nixlore.dev>
References: <68428@nixpkgs.nixlore.dev> <68428.patch.e4b89d6a4166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68428#discussion_r346032150
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cooldict/default.nix b/pkgs/development/python-modules/cooldict/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "zardus";
> +    repo = pname;
> +    rev = "32d56888b555f4513a0e41193bfa49e0e5497a7b";
> +    sha256 = "1nwf2gd6mx9nm0s9bg0xd5a7b286ph0789fnadri5yd8qqfwr50i";
> +  };
> +

I would be honest about the amount of testing the package has, and then add pythonImportsCheck to make sure that it doesn't immediate error when someone tries to use it.

```suggestion

  # no tests in repo
  doCheck = false;
  
  # verify imports still work
  pythonImportsCheck = [ "cooldict" ];
```
