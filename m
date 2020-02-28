From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: 4.4.0.r1 -> 5.6.1
Date: Fri, 28 Feb 2020 06:43:46 +0000
Message-ID: <81207.rc385531059@nixpkgs.nixlore.dev>
In-Reply-To: <81207.patch.276bfbc17e88@nixpkgs.nixlore.dev>
References: <81207@nixpkgs.nixlore.dev> <81207.patch.276bfbc17e88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81207#discussion_r385531059
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ulauncher/default.nix b/pkgs/applications/misc/ulauncher/default.nix
> @@ -11,22 +11,24 @@
> [...]
> -  version = "4.4.0.r1";
> +  version = "5.6.1";
>  
> +  # What should we do with this?
>    # Python 3 support is currently in development
>    # on the dev branch and 5.x.x releases
> -  disabled = ! python27Packages.isPy27;
> +  # disabled = ! python36Packages.isPy27;

I believe you should now disable it on python2.
```suggestion
  disabled = ! python36Packages.isPy3k;
```
