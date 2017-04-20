From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.typeguard: init at 2.3.1
Date: Thu, 20 Apr 2017 05:47:50 +0000
Message-ID: <25040.rc112370185@nixpkgs.nixlore.dev>
In-Reply-To: <25040.rc112369272@nixpkgs.nixlore.dev>
References: <25040@nixpkgs.nixlore.dev> <25040.rc112369272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25040#discussion_r112370185
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -23151,6 +23151,26 @@ in {
>      };
>    };
>  
> +  typeguard = buildPythonPackage rec {

There are test, but they are probably not available on pypi. If this is the case we usually download from github instead.
They can be run by adding `pytest` to `buildInputs` and override checkPhase:

```
checkPhase = "py.test .";
```
