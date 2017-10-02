From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install -I is broken
Date: Mon, 02 Oct 2017 13:47:15 +0000
Message-ID: <29986.c333539230@nixpkgs.nixlore.dev>
In-Reply-To: <29986@nixpkgs.nixlore.dev>
References: <29986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29986#issuecomment-333539230
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yegortimoshenko oh man, you're right, I just can't read bash that fluently. So, we see it gets passed to `extraBuildFlags` array, which is used in `closure()` function

https://github.com/NixOS/nixpkgs/blob/e9f1d8693a666af293d690fabe561eea29c748a1/nixos/modules/installer/tools/nixos-install.sh#L121-L123

which is used in this actual `nix-build` call

https://github.com/NixOS/nixpkgs/blob/e9f1d8693a666af293d690fabe561eea29c748a1/nixos/modules/installer/tools/nixos-install.sh#L127-L131

As you see, it involves 2 calls to nix-build, one propagates build flags, the other misses those.
