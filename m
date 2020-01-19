From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chatterino2: use wrapQtAppsHook, unstable-2019-05-11 -> v2.1.7, adopt as maintainer
Date: Sun, 19 Jan 2020 01:11:19 +0000
Message-ID: <77994.rc368257998@nixpkgs.nixlore.dev>
In-Reply-To: <77994.patch.4ef3f0e82e23@nixpkgs.nixlore.dev>
References: <77994@nixpkgs.nixlore.dev> <77994.patch.4ef3f0e82e23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77994#discussion_r368257998
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/chatterino2/default.nix b/pkgs/applications/networking/instant-messengers/chatterino2/default.nix
> @@ -1,28 +1,42 @@
> [...]
> +    sha256 = "0bbdzainfa7hlz5p0jfq4y04i3wix7z3i6w193906bi4gr9wilpg";
>      fetchSubmodules = true;
>    };
> -  nativeBuildInputs = [ qmake pkgconfig ];
> -  buildInputs = [ qtbase qtsvg qtmultimedia boost openssl ];
> +
> +  nativeBuildInputs = [
> +    wrapQtAppsHook

```suggestion
```
