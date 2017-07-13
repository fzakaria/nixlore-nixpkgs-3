From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nova-filters: bug fix and add maintainer
Date: Thu, 13 Jul 2017 20:13:40 +0000
Message-ID: <27343.rc127319303@nixpkgs.nixlore.dev>
In-Reply-To: <27343.rc127084562@nixpkgs.nixlore.dev>
References: <27343@nixpkgs.nixlore.dev> <27343.rc127084562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27343#discussion_r127319303
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/nova-filters/default.nix b/pkgs/applications/audio/nova-filters/default.nix
> @@ -16,6 +16,7 @@ stdenv.mkDerivation rec {
>      sed -i -e '4d' SConstruct
>      sed -i "s@mfpmath=sse@mfpmath=sse -I ${boost.dev}/include@g" SConstruct
>      sed -i "s@ladspa.h@${ladspaH}/include/ladspa.h@g" filters.cpp
> +    sed -i "s@LADSPA_HINT_SAMPLE_RATE, 0, 0.5@LADSPA_HINT_SAMPLE_RATE, 0.0001, 0.5@g" filters.cpp

Sorry for omitting that.
In the original code the user set frequencies have a range of 0 to samplerate/2.
At the same time the scaling is set to log, cause it's a frequency.
Since log 0 doesn't make sense here, I set the lower frequency to  0.0001*samplerate.
Not sure how elaborate I should be in my comment.
