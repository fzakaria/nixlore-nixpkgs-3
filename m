From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: add option to override footprint, symbol and 3d model locations
Date: Sat, 02 May 2020 12:13:36 +0000
Message-ID: <85456.c622944388@nixpkgs.nixlore.dev>
In-Reply-To: <85456@nixpkgs.nixlore.dev>
References: <85456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85456#issuecomment-622944388
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

huh, not sure why i wasn't added as a reviewer

i did not consider ease of use of mixed components
i suspect it's rare enough that the "do it manually" option is adequate
i think my approach would be to change versions.nix if i wanted to change the library used
#82634 moves libraries and base out of the let block, which may allow such a thing from nix

i overhauled most of the kicad package a while ago but didn't receive much feedback
the previous approach was to create links which left the env var way of overwriting those paths open
this unfortunately tied the compiled source to specific libraries (meaning i had to recompile every time i wanted to try another wrapping related change)
this remains the approach for the i18n because that can't be supplied as an env var

@matthuszagh if you end up reviewing the package, please tag me, or try me on IRC
