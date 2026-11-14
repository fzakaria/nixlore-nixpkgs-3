From: "RAVENz46" <RAVENz46@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-runtime: 3.32.0 -> 4.2.0, switch to rust runtime
Date: Sat, 14 Nov 2026 02:43:19 +0000
Message-ID: <572500.rc4571018611@nixpkgs.nixlore.dev>
In-Reply-To: <572500.patch.95ad44edf0d1@nixpkgs.nixlore.dev>
References: <572500@nixpkgs.nixlore.dev> <572500.patch.95ad44edf0d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572500#discussion_r4571018611
X-GitHub-Login: RAVENz46
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114024319.fv65ibeswn4MHQf3TrdoAdGwrEEhhFqkERS50boLMks@z>

> diff --git a/pkgs/by-name/ka/kata-runtime/package.nix b/pkgs/by-name/ka/kata-runtime/package.nix
> @@ -28,42 +47,101 @@ let
> [...]
> +      --replace-fail '&["/usr/sbin/useradd", "/sbin/useradd", "/bin/useradd"]' '&["${lib.getExe' shadow "useradd"}"]' \
> +      --replace-fail '&["/usr/sbin/userdel", "/sbin/userdel", "/bin/userdel"]' '&["${lib.getExe' shadow "userdel"}"]' \
> +      --replace-fail '&["/usr/sbin/nologin", "/sbin/nologin", "/bin/nologin"]' '&["${lib.getExe' shadow "nologin"}"]'
> +  '';
> +
> +  env = {
> +    # Use the system OpenSSL rather than building the vendored openssl-src
> +    OPENSSL_NO_VENDOR = 1;

This is not required anymore due to https://github.com/NixOS/nixpkgs/pull/537108 .
Just remove it.
