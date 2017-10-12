From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't overrideDerivation on systemd
Date: Thu, 12 Oct 2017 19:15:10 +0000
Message-ID: <30353.c336237874@nixpkgs.nixlore.dev>
In-Reply-To: <30353@nixpkgs.nixlore.dev>
References: <30353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30353#issuecomment-336237874
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~In any case, does it not make sense that it fails. You basically say here `derivation { }`, i.e., an empty derivation. `udev` is part of `systemd` if I'm correct so during evaluation references to `udev` will complain.~

In `all-packages.nix` it says `udev = systemd;`.
