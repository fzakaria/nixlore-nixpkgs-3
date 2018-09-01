From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvmi: fix libxenctrl dynamic loading
Date: Sat, 01 Sep 2018 11:56:45 +0000
Message-ID: <45865.c417854525@nixpkgs.nixlore.dev>
In-Reply-To: <45865@nixpkgs.nixlore.dev>
References: <45865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45865#issuecomment-417854525
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, dlopen does not work with Nix: https://nixos.org/nix-dev/2011-December/007413.html

That's not entirely true, and your reference is rather old.

Instead of patching the source to avoid `dlopen` (which works), the issue can be fixed by applying `patchelf` to fix the library's `rpath` after building. 

Including `autoPatchelfHook` provides a convenient way to do so, see  https://nixos.org/nixpkgs/manual/#ssec-setup-hooks. If it works, we generally preferred this approach because it avoids patching the source. Can you please give it a try?
