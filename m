From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iceshelf: init at unstable-2019-07-03
Date: Sat, 06 Jul 2019 01:16:13 +0000
Message-ID: <64235.rc300815570@nixpkgs.nixlore.dev>
In-Reply-To: <64235.patch.b7a1daf2bd7b@nixpkgs.nixlore.dev>
References: <64235@nixpkgs.nixlore.dev> <64235.patch.b7a1daf2bd7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64235#discussion_r300815570
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/iceshelf/default.nix b/pkgs/tools/backup/iceshelf/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +	src = fetchFromGitHub {
> +		owner = "mrworf";
> +		repo = pname;
> +		rev = "26768dde3fc54fa412e523eb8f8552e866b4853b";
> +		sha256 = "08rcbd14vn7312rmk2hyvdzvhibri31c4r5lzdrwb1n1y9q761qm";
> +  };
> +
> +  propagatedBuildInputs = [ git awscli ] ++ (with pythonPackages; [ python-gnupg ]);

code style wise I'd prefer

```suggestion
  propagatedBuildInputs = [ 
    awscli 
    git
    python3.pkgs.python-gnupg
  ];
```
