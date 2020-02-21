From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clingcon: init at 3.3.0
Date: Fri, 21 Feb 2020 22:39:36 +0000
Message-ID: <80719.rc382840015@nixpkgs.nixlore.dev>
In-Reply-To: <80719.patch.202c2a8effa5@nixpkgs.nixlore.dev>
References: <80719@nixpkgs.nixlore.dev> <80719.patch.202c2a8effa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80719#discussion_r382840015
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1451,6 +1451,8 @@ in
>  
>    clingo = callPackage ../applications/science/logic/potassco/clingo.nix { };
>  
> +  clingcon = callPackage ../applications/science/logic/potassco/clingcon.nix { };

If you'd like to add optional Python and Lua support, it might be a good idea to put 2 flavors of clingcon declared here:

```suggestion
  clingcon = callPackage ../applications/science/logic/potassco/clingcon.nix { };
  
  clingconFull = callPackage ../applications/science/logic/potassco/clingcon.nix {
    enablePython = true;
    enableLua = true;
  };
```
