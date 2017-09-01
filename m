From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Overhaul quicklisp-to-nix
Date: Fri, 01 Sep 2017 22:48:23 +0000
Message-ID: <28810.rc136677776@nixpkgs.nixlore.dev>
In-Reply-To: <28810.patch.d1e11cd41e68@nixpkgs.nixlore.dev>
References: <28810@nixpkgs.nixlore.dev> <28810.patch.d1e11cd41e68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28810#discussion_r136677776
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/quicklisp-to-nix-overrides.nix b/pkgs/development/lisp-modules/quicklisp-to-nix-overrides.nix
> @@ -23,9 +22,6 @@ in
>          cp "$out/lib/common-lisp/stumpwm/stumpwm" "$out/bin"
>        '';
>      };
> -    propagatedBuildInputs = (x.propagatedBuildInputs or []) ++ (with qlnp; [
> -      alexandria cl-ppcre clx
> -    ]);
>    };
>    iterate = skipBuildPhase;

If I understand your changes correctly, `skipBuildPhase` is now the default
