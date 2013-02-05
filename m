From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot download atlas3.9.67.tar.bz2 from any mirror
Date: Tue, 05 Feb 2013 01:27:04 +0000
Message-ID: <297.c13110165@nixpkgs.nixlore.dev>
In-Reply-To: <297@nixpkgs.nixlore.dev>
References: <297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297#issuecomment-13110165
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should get the file from hydra automatically.
downloading `http://nixos.org/binary-cache/nar/18vmn38y7laadjyiddp1dp5vgi6zqixyn6lmk7ky68ishlxd78xg.nar.bz2' to`/nix/store/j9x7fhk66ks3rrvldic43awjgigivg5l-atlas-3.9.67'

Adding the channel should fix it (and likely save much other building).
$ nix-channel --add http://nixos.org/channels/nixpkgs-unstable
$ nix-channel --update
