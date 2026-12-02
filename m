From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] c-blosc2: 3.5.0 -> 3.7.0, python3Packages.blosc2: 4.14.1 -> 4.16.0
Date: Wed, 02 Dec 2026 19:30:03 +0000
Message-ID: <591727.rc4774823270@nixpkgs.nixlore.dev>
In-Reply-To: <591727.rc4745432050@nixpkgs.nixlore.dev>
References: <591727@nixpkgs.nixlore.dev> <591727.rc4745432050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591727#discussion_r4774823270
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202193003.14qwLnVtkJiDhbTZvLDpbqKU8vOiBob3ePXw3eShuuM@z>

> diff --git a/pkgs/development/python-modules/blosc2/default.nix b/pkgs/development/python-modules/blosc2/default.nix
> @@ -81,7 +85,14 @@ buildPythonPackage rec {
>        owner = "Blosc";
>        repo = "minicc";
>        rev = tinyccRev;
> -      hash = "sha256-qLomeOAw0ipIJOo8/GtBEa1ZsjVtEDlb3/ph7uMcsZk=";
> +      hash = "sha256-177sul+ZYx5+RSi5uN+tRC4XgyPRDAmT2zWjqmnAxy0=";
> +    })
> +    (fetchFromGitHub {

This would require more hacking because the miniexpr build process is designed to directly integrate `yyjson.c`, so at the very least I'd have to intercept the source from the `yyjson` package, at which point we'd not be getting the advantage of any patches we'd tried to apply in nixpkgs.. anyway it's not hacking time I have available to me.
