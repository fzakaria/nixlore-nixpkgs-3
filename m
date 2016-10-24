From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] octave: darwin fix
Date: Mon, 24 Oct 2016 19:22:55 +0000
Message-ID: <19816.c255839241@nixpkgs.nixlore.dev>
In-Reply-To: <19816@nixpkgs.nixlore.dev>
References: <19816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19816#issuecomment-255839241
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I meant was something more like the [`julia` definition](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L4980). Since this aspect of `octave` seems to only be a problem on `darwin`, we could say `openblas = if stdenv.isDarwin openblasCompat else openblas;` when calling the `octave` function from `all-packages`.

I don't know how important this consistency is, but some effort was taken to rationalize the various numerical computation components by @ttuegel I think.
