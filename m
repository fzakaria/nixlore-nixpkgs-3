From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arm64: no go (golang is not supported)
Date: Fri, 29 Sep 2017 17:54:11 +0000
Message-ID: <24878.c333194756@nixpkgs.nixlore.dev>
In-Reply-To: <24878@nixpkgs.nixlore.dev>
References: <24878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24878#issuecomment-333194756
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The root cause seems to be that you ran out of memory, see `cannot allocate memory` in the log. You won't have to build `go` once it is in binary caches (`if stdenv.isAarch64 then "arm64"` is already in `master`). Alternatively you can skip tests by replacing `./all.bash` with `./make.bash` in that `1.9.nix`.
