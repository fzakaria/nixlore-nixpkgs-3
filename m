From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folding@home: 6.02 -> 7.5.1
Date: Fri, 13 Mar 2020 19:56:47 +0000
Message-ID: <82192.rc392439191@nixpkgs.nixlore.dev>
In-Reply-To: <82192.patch.583bbf643d72@nixpkgs.nixlore.dev>
References: <82192@nixpkgs.nixlore.dev> <82192.patch.583bbf643d72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82192#discussion_r392439191
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/foldingathome/viewer.nix b/pkgs/applications/science/misc/foldingathome/viewer.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  src =
> +    if stdenv.hostPlatform.system == "x86_64-linux" then
> +      fetchurl {
> +        url = "https://download.foldingathome.org/releases/public/release/fahviewer/debian-stable-64bit/v${majMin}/fahviewer_${version}_amd64.deb";
> +        hash = "sha256-yH0zGjX8aNBEJ5lq7wWydcpp2rO+9Ah++q9eJ+ldeyk=";
> +      }
> +    else throw "${pname}-${version} is not supported on ${stdenv.hostPlatform.system}";

`meta.platforms = [ "x86_64-linux" ];` is already set
```suggestion
      fetchurl {
        url = "https://download.foldingathome.org/releases/public/release/fahviewer/debian-stable-64bit/v${majMin}/fahviewer_${version}_amd64.deb";
        hash = "sha256-yH0zGjX8aNBEJ5lq7wWydcpp2rO+9Ah++q9eJ+ldeyk=";
      };
```
