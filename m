From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-tweak: init at 20.10.0
Date: Sat, 25 Apr 2020 12:54:41 +0000
Message-ID: <85955.rc415057444@nixpkgs.nixlore.dev>
In-Reply-To: <85955.r400388620@nixpkgs.nixlore.dev>
References: <85955@nixpkgs.nixlore.dev> <85955.r400388620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85955#discussion_r415057444
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mate-tweak/default.nix b/pkgs/tools/misc/mate-tweak/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +  '';
> +
> +  preDistPhases = [ "fixPaths" ];
> +
> +  fixPaths = ''
> +    dataLoc=$(echo "$out/${python3.sitePackages}/nix/store/"*)
> +    mv -v $dataLoc/share/* $out/share
> +    mv -v $dataLoc/lib/* $out/lib

No need to call `echo`. Also remove the now empty directories whose sub directories have been moved.

```
    mv -v $out/${python3Packages.python.sitePackages}/nix/store/*/lib/* $out/lib
    mv -v $out/${python3Packages.python.sitePackages}/nix/store/*/share/* $out/share
    rm -r $out/${python3Packages.python.sitePackages}/nix
```
