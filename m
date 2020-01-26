From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-fan: init at 0.0.6
Date: Sun, 26 Jan 2020 18:38:01 +0000
Message-ID: <78474.rc371020534@nixpkgs.nixlore.dev>
In-Reply-To: <78474.patch.464f70750480@nixpkgs.nixlore.dev>
References: <78474@nixpkgs.nixlore.dev> <78474.patch.464f70750480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78474#discussion_r371020534
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -147,6 +147,8 @@ in {
>  
>    alerta-server = callPackage ../development/python-modules/alerta-server { };
>  
> +  amdgpu-fan = callPackage ../tools/video/amdgpu-fan { };

generally you'll want to add this to `pkgs/development/python-modules/amdgpu-fan` if you want to keep this as an importable module.

Then in `top-level/all-packages.nix`, you'll want to add:
```
  amdgpu-fan = with python3Packages; toPythonApplication amdgpu-fan;
```

Then use the top-level alias whenever you want to use the application shipped with the package. The toPythonApplication is important because the package wont leak python module information, so you can use many interpreters in the same shell
