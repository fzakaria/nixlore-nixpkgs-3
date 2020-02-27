From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-fan: init at 0.0.6
Date: Thu, 27 Feb 2020 20:30:07 +0000
Message-ID: <78474.rc385354430@nixpkgs.nixlore.dev>
In-Reply-To: <78474.patch.464f70750480@nixpkgs.nixlore.dev>
References: <78474@nixpkgs.nixlore.dev> <78474.patch.464f70750480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78474#discussion_r385354430
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/amdgpu-fan/default.nix b/pkgs/development/python-modules/amdgpu-fan/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace setup.py --replace 'PROJECTVERSION' '${version}'
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Python controller for amdgpu fan";
> +    homepage = https://github.com/chestm007/amdgpu-fan;

```suggestion
    homepage = "https://github.com/chestm007/amdgpu-fan";
```
