From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macOS Sierra and Haskell "malformed mach-o: load commands size"
Date: Wed, 12 Jul 2017 16:44:58 +0000
Message-ID: <22810.c314828025@nixpkgs.nixlore.dev>
In-Reply-To: <22810@nixpkgs.nixlore.dev>
References: <22810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22810#issuecomment-314828025
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to make sure I understand: the issue is that GHC passes a ton of `-L` and `-l` options to `ld`, resulting in a Mach-O file with a ton of library load commands (all pretty long due to `/nix/store/longhashjunk`) which goes over some limit in `dyld`. Is that right?

If so, there's another somewhat hacky option, if `ld` is willing to spit those files out and it's just `dyld` that refuses to consume them.
