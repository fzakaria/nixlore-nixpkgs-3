From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nova-filters: bug fix and add maintainer
Date: Wed, 12 Jul 2017 22:04:58 +0000
Message-ID: <27343.rc127084562@nixpkgs.nixlore.dev>
In-Reply-To: <27343.patch.df7ad644c901@nixpkgs.nixlore.dev>
References: <27343@nixpkgs.nixlore.dev> <27343.patch.df7ad644c901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27343#discussion_r127084562
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/nova-filters/default.nix b/pkgs/applications/audio/nova-filters/default.nix
> @@ -16,6 +16,7 @@ stdenv.mkDerivation rec {
>      sed -i -e '4d' SConstruct
>      sed -i "s@mfpmath=sse@mfpmath=sse -I ${boost.dev}/include@g" SConstruct
>      sed -i "s@ladspa.h@${ladspaH}/include/ladspa.h@g" filters.cpp
> +    sed -i "s@LADSPA_HINT_SAMPLE_RATE, 0, 0.5@LADSPA_HINT_SAMPLE_RATE, 0.0001, 0.5@g" filters.cpp

Can you explain what this change does in a comment above?
