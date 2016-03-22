From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] Use fix and extend function for all-packages.nix
Date: Tue, 22 Mar 2016 01:58:38 +0000
Message-ID: <14000.c199583536@nixpkgs.nixlore.dev>
In-Reply-To: <14000@nixpkgs.nixlore.dev>
References: <14000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14000#issuecomment-199583536
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I will check that later, but my guess is that when I separated the stdenv to use `with pkgs` instead of `with self` (commit 020bb40), I left over a few bindings which are unfortunately redefined by `stdenvOverrides`.

Thus my guess is that the `gcc` variable of `gcc_multi`[1] is now bound to the `stage4` [2], instead of the all-packages one [3].

[1] https://github.com/nbp/nixpkgs-2/blob/fix-extend/pkgs/top-level/all-packages.nix#L3976
[2] https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/linux/default.nix#L304
[3] https://github.com/nbp/nixpkgs-2/blob/fix-extend/pkgs/top-level/all-packages.nix#L4087
