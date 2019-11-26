From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 7.1.2 -> 7.4.0-exp1 (python 3)
Date: Tue, 26 Nov 2019 01:37:44 +0000
Message-ID: <74195.rc350506738@nixpkgs.nixlore.dev>
In-Reply-To: <74195.rc350464995@nixpkgs.nixlore.dev>
References: <74195@nixpkgs.nixlore.dev> <74195.rc350464995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74195#discussion_r350506738
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/tribler/default.nix b/pkgs/applications/networking/p2p/tribler/default.nix
> @@ -1,48 +1,50 @@
> [...]
>    };
>  
>    buildInputs = [
> -    pythonPackages.python
> -    pythonPackages.wrapPython
> +    python3Packages.python
> +    python3Packages.wrapPython
>      makeWrapper

imagemagick: was used to strip ICC profiles from UI graphics that used to cause issues: https://github.com/Tribler/tribler/pull/1561. I ditched that now and also moved those two deps into nativeBuildInputs.
