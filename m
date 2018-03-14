From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Request For Testing] pkgs: libpulseaudio -> libcardiacarrest; nixos: override when running PA daemon
Date: Wed, 14 Mar 2018 03:47:31 +0000
Message-ID: <36881.c372895804@nixpkgs.nixlore.dev>
In-Reply-To: <36881@nixpkgs.nixlore.dev>
References: <36881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36881#issuecomment-372895804
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 Also, I think that if what you actually want is fast rebuilds (for security and stuff), you don't actually need most of that is discussed in that issue. Proper `ccache stdenv` (or, harder, `nix-build` build phases caching) would be able to achieve very fast rebuild times with minimal purity loses too. And super-hot fixes can be made with `LD_LIBRARY_PATH`/`RPATH` overrides.
