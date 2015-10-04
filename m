From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Sun, 04 Oct 2015 17:24:29 +0000
Message-ID: <7701.c145367742@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-145367742
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, now I'm running my NixOS on this branch!
- The boot problems were probably fixed by a changed approach to systemd/udev b44d846990d7.
- As noted above, some KDE packages were failing to locate pcre or automoc, but I just added those.
- libsodium had problems even on x86_64-linux, but not anymore c83b59130.
- Many other small build problems got fixed.

The switch to gcc-5 (and others) are queued for evaluation on staging now, so I don't expect staging this PR before we stabilize that a bit. Also, I merged latest systemd branch into this one (due to possible interactions with that udev rework).
