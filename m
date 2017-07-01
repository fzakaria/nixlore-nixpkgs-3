From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs Contributors Guide refers to unquoted variables
Date: Sat, 01 Jul 2017 08:21:36 +0000
Message-ID: <26951.c312418817@nixpkgs.nixlore.dev>
In-Reply-To: <26951@nixpkgs.nixlore.dev>
References: <26951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26951#issuecomment-312418817
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If your real use case was to have a relocatable nix store as you brought up in a [unrelated discussion](  https://github.com/NixOS/rfcs/pull/11#issuecomment-312386334) (please don't do that, that was rude) there is an easier solution. You can use [nix-user-chroot](https://github.com/lethalman/nix-user-chroot) or [proot](https://github.com/Mic92/nix2aci/blob/master/ci/install-nix.sh) to move the nix store to arbitrary locations. It is also more efficient, since it does not require to recompile everything, because of the changing prefix.
