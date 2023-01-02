From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchpatch: ignores file renames
Date: Mon, 02 Jan 2023 21:57:17 +0000
Message-ID: <32084.c1369233316@nixpkgs.nixlore.dev>
In-Reply-To: <32084@nixpkgs.nixlore.dev>
References: <32084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32084#issuecomment-1369233316
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is `fetchpatch2` supposed to fix this issue? 

Yep

> I'm trying to apply [teeworlds/teeworlds@86d6687](https://github.com/teeworlds/teeworlds/commit/86d6687ef07f7f05457a7f67537b650656b13820), which only renames files and nothing else and I get the error message `error: Normalized patch '/build/patch' is empty (while the fetched file was not)!`.

If youre already using it then experiment with https://github.com/nixos/nixpkgs/blob/41877098f3ac00295a2a9d5e5846201b969a689b/pkgs/build-support/fetchpatch/default.nix#L39 and see if you can get it working

If not, then it's a upstream issue
