From: "Quarub" <Quarub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add optional manylinux1 (PEP 513) support for Python
Date: Sat, 01 Jun 2019 20:20:05 +0000
Message-ID: <55812.c497974787@nixpkgs.nixlore.dev>
In-Reply-To: <55812@nixpkgs.nixlore.dev>
References: <55812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55812#issuecomment-497974787
X-GitHub-Login: Quarub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry @thomasjm , I had to deal with some tasks.
Now to what I did:
1. Run `git clone https://github.com/FRidh/nixpkgs.git -b manylinux1`
2. Add `setupHook = ''autoPatchelfHook'';` to `/to/where/you/cloned/nixpkgs/pkgs/development/python-modules/manylinux1/default.nix` (what FRidh suggested to do).
3. Run `nix-shell -I nixpkgs=/to/where/you/cloned/nixpkgs` in the directory with the following files:
[`pack.nix`](https://pastebin.com/kuBXSmy2)
[`nes-py.nix`](https://pastebin.com/dz7VHiW4)
[`gymmario.nix`](https://pastebin.com/DbbNyMxu)
[`opencv4.nix`](https://pastebin.com/YBZwty6P)
[`shell.nix`](https://pastebin.com/3TCkswrV)
It will take some time due to the rebuild needed (as shown in the labels of this request).
4. In the nix-shell run the first example of the readme from the [gym-super-mario-bros repo](https://github.com/Kautenja/gym-super-mario-bros)
5. See Mario jump around randomly in a small window.

Btw. if you spot something I could improve in the expressions, please tell me. For example I just figured that I could replace `<nixpkgs>` in `pack.nix` with `/to/where/you/cloned/nixpkgs` so I don't need to use the `-I` option.
