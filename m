From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Add ungoogled flag to enable ungoogled-chromium patches
Date: Fri, 14 Dec 2018 20:00:22 +0000
Message-ID: <51195.c447438102@nixpkgs.nixlore.dev>
In-Reply-To: <51195@nixpkgs.nixlore.dev>
References: <51195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51195#issuecomment-447438102
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what are the remaining possible permutations of the build flags x dependencies? (Excluding harfbuzz and freetype since they are vendored in the source anyway).

Haven't kept track, sorry ... I just kept fixing build errors, but I don't know exactly what to do with the `lld` error. Not a C++ expert and I won't have much time in the next couple of weeks ...

Btw, if you want to work on this, I recommend building it with `--keep-failed` and then trying quick rebuilds with something like: `sudo nix-shell . -A chromiumUngoogled.browser --run 'eval "$configurePhase";  eval "$buildPhase"'`
