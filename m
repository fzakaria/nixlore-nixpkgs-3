From: "cryptism" <cryptism@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UEFI-booted NixOS keeps at least 2 generations in the boot table
Date: Thu, 05 Feb 2015 19:22:21 +0000
Message-ID: <6175.c73108792@nixpkgs.nixlore.dev>
In-Reply-To: <6175@nixpkgs.nixlore.dev>
References: <6175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6175#issuecomment-73108792
X-GitHub-Login: cryptism
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can appreciate that the new generation wouldn't be be garbage collecting the previous one for as long as the session is still alive – I suppose I was trying to illustrate that there is no way to erase the boot entry from `nixos-rebuild` in conjunction with nix's garbage collection command.

Perhaps I should rephrase the issue – should there be an option in `nixos-rebuild` that purges all entries from the boot table excluding the one just built? Is there confidence that NixOS's system building is reliable enough to boot into the newest system config without needing to fall back to the previous?
