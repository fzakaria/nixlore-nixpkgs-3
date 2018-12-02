From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scilab-bin: adding application launchers
Date: Sun, 02 Dec 2018 07:52:28 +0000
Message-ID: <51363.rc238088166@nixpkgs.nixlore.dev>
In-Reply-To: <51363.patch.10f40f3ac601@nixpkgs.nixlore.dev>
References: <51363@nixpkgs.nixlore.dev> <51363.patch.10f40f3ac601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51363#discussion_r238088166
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/scilab-bin/default.nix b/pkgs/applications/science/math/scilab-bin/default.nix
> @@ -61,10 +61,40 @@ stdenv.mkDerivation rec {
> [...]
> +      mv $path $newpath
> +    done
> +
> +    # Removing emptied folders
> +    rm -rf $out/opt/scilab-${ver}/share/{applications,icons}
> +
> +    # Moving other share/ folders
> +    mv $out/opt/scilab-6.0.1/share/{appdata,locale,mime} $out/share

```suggestion
    mv $out/opt/scilab-${ver}/share/{appdata,locale,mime} $out/share
```
