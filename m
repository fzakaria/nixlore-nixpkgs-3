From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added composable version of `filterSource` to `lib`
Date: Tue, 02 Jan 2018 17:29:47 +0000
Message-ID: <33312.c354822970@nixpkgs.nixlore.dev>
In-Reply-To: <33312@nixpkgs.nixlore.dev>
References: <33312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33312#issuecomment-354822970
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy One other thing we should probably think about is how `callCabal2nix` will make use of this. You suggested using `src.type or "" == "derivation"` to select which sources can't be filtered, but as you said, it's non-exhaustive. In particular, the only case that matters IMO is when `src` is itself a `builtins.filterSource`. I'd be ok with just failing in this case if `callCabal2nix` were a new feature, since users could just use `lib.filterSource`. But that's not acceptable since we have to be backward compatible.
