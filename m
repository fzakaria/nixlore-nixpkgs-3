From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: can't cross compile
Date: Thu, 28 Apr 2016 20:07:49 +0000
Message-ID: <14664.c215546709@nixpkgs.nixlore.dev>
In-Reply-To: <14664@nixpkgs.nixlore.dev>
References: <14664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14664#issuecomment-215546709
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`separateDebugInfo = true` is within the crossDrv, but not nativeDrv. This is one of the few places in the entire nixpkgs tree where the feature is used, and it doesn't work, at least for the arch I'm targeting. I'm confused as to why it's even there. What good is it to produce an empty tree? I'll try to debug further; I just need to rebuild the whole thing again since I lost the output.

Incidentally, is is possible to complete building a derivation that's failed, but preserved with `--keep-failed`? §14.4.1 of the manual doesn't show any way to complete the build, only debug the phases individually. Basically, I want the Nix equivalent of `ebuild install qmerge` from Gentoo.
