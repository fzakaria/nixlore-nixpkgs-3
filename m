From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] googleAuthenticator: 1.0 -> 1.03
Date: Fri, 30 Dec 2016 02:37:59 +0000
Message-ID: <21491.rc94198708@nixpkgs.nixlore.dev>
In-Reply-To: <21491.rc94144143@nixpkgs.nixlore.dev>
References: <21491@nixpkgs.nixlore.dev> <21491.rc94144143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21491#discussion_r94198708
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/google-authenticator/default.nix b/pkgs/os-specific/linux/google-authenticator/default.nix
> @@ -1,27 +1,28 @@
> [...]
>    };
>  
> -  buildInputs = [ pam ];
> +  buildInputs = [ autoreconfHook pam ];
>  
>    preConfigure = ''
> -    sed -i 's|libqrencode.so.3|${qrencode}/lib/libqrencode.so.3|' google-authenticator.c
> +    sed -i "s|libqrencode.so.3|$qrencode/lib/libqrencode.so.3|" src/google-authenticator.c

Yes, but `qrencode` isn't an environment variable here.

`set -u` before this errors:

```
/nix/store/gqkczsmhc596isabbl5p2dw1i5rmwqks-stdenv/setup: line 70: qrencode: unbound variable
```
