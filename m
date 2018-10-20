From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitty: fix locating libstartup-notification-1
Date: Sat, 20 Oct 2018 17:38:22 +0000
Message-ID: <48747.rc226834257@nixpkgs.nixlore.dev>
In-Reply-To: <48747.rc226831903@nixpkgs.nixlore.dev>
References: <48747@nixpkgs.nixlore.dev> <48747.rc226831903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48747#discussion_r226834257
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kitty/default.nix b/pkgs/applications/misc/kitty/default.nix
> @@ -29,8 +29,8 @@ buildPythonApplication rec {
>    outputs = [ "out" "terminfo" ];
>  
>    postPatch = ''
> -    substituteInPlace kitty/utils.py \

Hm, the other substitution in the Makefile is f[ishy too](https://hydra.nixos.org/build/82946154/log):
```PYTHONPATH=YTHONPATH:.. HOME=MPDIR/nowhere sphinx-build -M html "." "_build" -T  ```
The variable substituioons without curly brackets are invalid in makefiles. Will fix it too.
