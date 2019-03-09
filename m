From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.rfc3986: fix pytest dependency
Date: Sat, 09 Mar 2019 16:35:45 +0000
Message-ID: <57119.rc264005524@nixpkgs.nixlore.dev>
In-Reply-To: <57119.patch.47dd2b4c6ec5@nixpkgs.nixlore.dev>
References: <57119@nixpkgs.nixlore.dev> <57119.patch.47dd2b4c6ec5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57119#discussion_r264005524
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rfc3986/default.nix b/pkgs/development/python-modules/rfc3986/default.nix
> @@ -10,7 +10,7 @@ buildPythonPackage rec {
>      sha256 = "1qf4dyxvjs7mxrxc0gr7gzyn4iflb2wgq01r5pzrxac8rnvy8fmw";
>    };
>  
> -  buildInputs = [ pytest ];
> +  checkInputs = [ pytest ];
>    checkPhase = ''
>      py.test

```suggestion
    pytest
```

Old command
