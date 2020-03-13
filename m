From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folding@home: 6.02 -> 7.5.1
Date: Fri, 13 Mar 2020 19:58:31 +0000
Message-ID: <82192.rc392439841@nixpkgs.nixlore.dev>
In-Reply-To: <82192.patch.583bbf643d72@nixpkgs.nixlore.dev>
References: <82192@nixpkgs.nixlore.dev> <82192.patch.583bbf643d72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82192#discussion_r392439841
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/foldingathome/control.nix b/pkgs/applications/science/misc/foldingathome/control.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  src =
> +    if stdenv.hostPlatform.system == "x86_64-linux" then
> +      fetchurl {
> +        url = "https://download.foldingathome.org/releases/public/release/fahcontrol/debian-stable-64bit/v${majMin}/fahcontrol_${version}-1_all.deb";
> +        hash = "sha256-ydN4I6vmZpI9kD+/TXxgWc+AQqIIlUvABEycWmY1tNg=";
> +      }
> +    else throw "${pname}-${version} is not supported on ${stdenv.hostPlatform.system}";

```suggestion
  src = fetchurl {
        url = "https://download.foldingathome.org/releases/public/release/fahcontrol/debian-stable-64bit/v${majMin}/fahcontrol_${version}-1_all.deb";
        hash = "sha256-ydN4I6vmZpI9kD+/TXxgWc+AQqIIlUvABEycWmY1tNg=";
      };
```
