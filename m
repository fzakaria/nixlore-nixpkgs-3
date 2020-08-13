From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadow: add runtime-shell.patch for cross-compilation
Date: Thu, 13 Aug 2020 17:32:19 +0000
Message-ID: <87437.rc470123337@nixpkgs.nixlore.dev>
In-Reply-To: <87437.patch.c30317ffe999@nixpkgs.nixlore.dev>
References: <87437@nixpkgs.nixlore.dev> <87437.patch.c30317ffe999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87437#discussion_r470123337
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/shadow/default.nix b/pkgs/os-specific/linux/shadow/default.nix
> @@ -38,8 +39,11 @@ stdenv.mkDerivation rec {
>        # Obtain XML resources from XML catalog (patch adapted from gtk-doc)
>        ./respect-xml-catalog-files-var.patch
>        dots_in_usernames
> +      ./runtime-shell.patch
>      ];
>  
> +  RUNTIME_SHELL = "${bash}/bin/sh";

```suggestion
  RUNTIME_SHELL = runtimeShell;
```

I think this might be preferable? The only real difference is that `runtimeShell` points to `${bash}/bin/bash`.
