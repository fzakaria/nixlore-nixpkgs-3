From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] googleAuthenticator: 1.0 -> 1.03
Date: Thu, 29 Dec 2016 22:31:52 +0000
Message-ID: <21491.rc94187608@nixpkgs.nixlore.dev>
In-Reply-To: <21491.rc94144143@nixpkgs.nixlore.dev>
References: <21491@nixpkgs.nixlore.dev> <21491.rc94144143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21491#discussion_r94187608
X-GitHub-Login: aneeshusa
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

I like to use environment variables where possible over Nix antiquotations. Here it doesn't make a difference. However, with `version` and other values that can't be `override`n easily, it makes it easier to call `updateAttrs` since the old value of e.g. `version` isn't baked into the various shell snippets.
