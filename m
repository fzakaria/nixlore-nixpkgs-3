From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add haskell-ide-engine.
Date: Mon, 01 Jan 2018 22:50:57 +0000
Message-ID: <32947.c354682643@nixpkgs.nixlore.dev>
In-Reply-To: <32947@nixpkgs.nixlore.dev>
References: <32947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32947#issuecomment-354682643
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy this sounds to be true, but I swear this hit this when working on the darwin dynamic linking stuff. The previous attempt earlier in the build (say `preConfigure`) would but a a bunch of symlinks in there to avoid using as many RPATHs`. If the first  build failed then on the second attempt it would fail because for some reason $out wasn't cleaned out and the symlinks would still be there.
