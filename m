From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccache: enable build on macOS
Date: Sat, 17 Sep 2016 19:03:20 +0000
Message-ID: <18135.rc79290036@nixpkgs.nixlore.dev>
In-Reply-To: <18135.rc79279873@nixpkgs.nixlore.dev>
References: <18135@nixpkgs.nixlore.dev> <18135.rc79279873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18135#discussion_r79290036
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/ccache/default.nix b/pkgs/development/tools/misc/ccache/default.nix
> @@ -15,43 +15,46 @@ let ccache = stdenv.mkDerivation rec {
>      substituteInPlace Makefile.in --replace 'objs) $(extra_libs)' 'objs)'
>    '';
>  
> -  doCheck = true;
> +  doCheck = !stdenv.isDarwin;

We frequently see issues with tests on darwin because `$TMPDIR` is set to something long (usually related to unix sockets) perhaps this helps.

```
preCheck = ''
  export TMPDIR=/tmp
'';
```
