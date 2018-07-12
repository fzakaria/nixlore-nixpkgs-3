From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termite: Add support for macOS
Date: Thu, 12 Jul 2018 19:11:05 +0000
Message-ID: <43415.rc202147664@nixpkgs.nixlore.dev>
In-Reply-To: <43415.patch.efe5815889b0@nixpkgs.nixlore.dev>
References: <43415@nixpkgs.nixlore.dev> <43415.patch.efe5815889b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43415#discussion_r202147664
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/termite/default.nix b/pkgs/applications/misc/termite/default.nix
> @@ -7,16 +7,17 @@ let
> [...]
>      };
> 
>      # https://github.com/thestinger/termite/pull/516
> -    patches = [ ./url_regexp_trailing.patch ];
> -
> -    postPatch = "sed '1i#include <math.h>' -i termite.cc";
> +    patches = [ ./url_regexp_trailing.patch
> +                ] ++ lib.optional stdenv.isDarwin ./fix_macos.patch;

This makes the addition of the `<errno.h>` header conditional on using Darwin, please preserve the existing behavior :).

(I suppose either split up the patch or keep the sed line from before and use it unconditionally like we do now?)
