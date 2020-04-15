From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Build with VA-API but disable it by default
Date: Wed, 15 Apr 2020 10:11:01 +0000
Message-ID: <85253.rc408731085@nixpkgs.nixlore.dev>
In-Reply-To: <85253.rc408508097@nixpkgs.nixlore.dev>
References: <85253@nixpkgs.nixlore.dev> <85253.rc408508097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85253#discussion_r408731085
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
> @@ -127,6 +127,10 @@ let
>          cp -a ${widevineCdm}/WidevineCdm $out/libexec/chromium/
>        ''
>      else browser;
> +
> +  optionalVaapiFlags = lib.optionalString
> +    (!enableVaapi)

Normally, but we changed that behaviour (see the linked PR and issue for the discussion).
