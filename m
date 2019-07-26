From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purple-matrix: pname, fix cflags, restore hardening
Date: Fri, 26 Jul 2019 18:33:08 +0000
Message-ID: <65427.rc307863085@nixpkgs.nixlore.dev>
In-Reply-To: <65427.patch.e651f5d51683@nixpkgs.nixlore.dev>
References: <65427@nixpkgs.nixlore.dev> <65427.patch.e651f5d51683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65427#discussion_r307863085
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-matrix/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-matrix/default.nix
> @@ -1,21 +1,23 @@
> [...]
>  
>    nativeBuildInputs = [ pkgconfig ];
>    buildInputs = [ pidgin json-glib glib http-parser sqlite olm libgcrypt ];
>  
> -  hardeningDisable = [ "fortify" ]; # upstream compiles with -O0
> +  # Drop bad CFLAGS
> +  postPatch = ''
> +    substituteInPlace Makefile.common --replace "-O0 -Werror" ""

Does this work?

```
NIX_CFLAGS_COMPILE = ["-O3" "-Wno-error"];
```

This would be more robust then sed patching.
