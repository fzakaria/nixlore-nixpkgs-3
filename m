From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildbot: 0.9.0.post1 -> 0.9.3
Date: Fri, 03 Feb 2017 18:10:04 +0000
Message-ID: <22297.rc99390659@nixpkgs.nixlore.dev>
In-Reply-To: <22297.rc99370713@nixpkgs.nixlore.dev>
References: <22297@nixpkgs.nixlore.dev> <22297.rc99370713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22297#discussion_r99390659
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/buildbot/plugins.nix b/pkgs/development/tools/build-managers/buildbot/plugins.nix
> @@ -26,14 +26,14 @@ in {
> [...]
> -    version = "0.9.0.post1";
> +    version = "0.9.3";
>  
>      # NOTE: wheel is used due to buildbot circular dependency
>      format = "wheel";
>  
>      src = fetchurl {
> -      url = "https://pypi.python.org/packages/02/d0/fc56ee27a09498638a47dcc5637ee5412ab7a67bfb4b3ff47e041f3d7b66/${name}-py2-none-any.whl";

Oh, interesting, the name is `buildbot_www-0.9.3-py2-none-any.whl `, so
```
fetchPypi {
  pname = "buildbot_www"; # or maybe inherit
  inherit version;
  python = "py2"; # Apparently its only compatible with Python 2.
  sha256 =  "c74951afae4520a202ec4f2265d646238bcebfb85ad0ac03d9964dcfaa79ef79";
};
```
should work.

In case any of the optional arguments has to be changed its perhaps not worth using this function instead of just using the link. What you choose is up to you.
