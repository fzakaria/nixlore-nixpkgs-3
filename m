From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Composable docker images with Nix
Date: Thu, 17 Dec 2015 19:50:43 +0000
Message-ID: <11156.c165563637@nixpkgs.nixlore.dev>
In-Reply-To: <11156@nixpkgs.nixlore.dev>
References: <11156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11156#issuecomment-165563637
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rvl thanks for testing.
- Well, they don't have a v2 so... :)
- Derivations have to be reproducible. You have to think they are addressed by hash, not by time. That's for any derivation in nix, not only docker images. I understand that's ugly, it's as ugly as running uname on NixOS.
- It's handy just in case we need to tweak the result further. If in the future you have to re-indent, that would break the blame.
- Yes, it's possible with runInLinuxVM but also like with any other nixos test. There's even a docker test already for nixos.
