From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Wayland Support
Date: Thu, 05 Feb 2015 09:07:48 +0000
Message-ID: <5071.c73014951@nixpkgs.nixlore.dev>
In-Reply-To: <5071@nixpkgs.nixlore.dev>
References: <5071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5071#issuecomment-73014951
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@auntieNeo consider checking journalctl, most likely you find the reason of the crash there.

About core dumps, it may be worthwhile for you to look at this function: https://github.com/NixOS/nixpkgs/blob/8d49e87decc73b57f42f25b81a734fd7e026c036/pkgs/misc/misc.nix#L114

It will tweak the build of a derivation to include debug symbols.

Also another think you should note, is that opengl needs `LD_LIBRARY_PATH` to be correctly set. It's done by default on user environments, don't know if it's also in systemd service variables by default.
