From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pd plugins
Date: Fri, 08 Dec 2017 22:39:38 +0000
Message-ID: <32465.rc155892561@nixpkgs.nixlore.dev>
In-Reply-To: <32465.patch.abf20c0f9b13@nixpkgs.nixlore.dev>
References: <32465@nixpkgs.nixlore.dev> <32465.patch.abf20c0f9b13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32465#discussion_r155892561
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pd-plugins/cyclone/default.nix b/pkgs/applications/audio/pd-plugins/cyclone/default.nix
> @@ -1,32 +1,44 @@
> [...]
> +        # sed -i 's|#include "m_imp.h"|#include "${puredata}/include/pd/m_imp.h"|g' $file
> +      # done
> +  # '';
> +
> +  # installPhase = ''
> +    # mkdir -p $out/cyclone
> +    # cp -r bin/* $out/cyclone
> +  # '';

Just delete the commented out code.
