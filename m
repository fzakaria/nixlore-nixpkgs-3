From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: game dev tycoon doesn't work
Date: Fri, 02 Feb 2018 14:53:55 +0000
Message-ID: <33218.c362607750@nixpkgs.nixlore.dev>
In-Reply-To: <33218@nixpkgs.nixlore.dev>
References: <33218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33218#issuecomment-362607750
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An another issue with current Steam approach.

Recent nixpkgs got libva library updated from version 1.7.3 to version 2.0.0, and so library name under nix Steam chroot changed from libva.so.1 to libva.so.2, but games still use libva.so.1 and this is also what official Steam lands.

While Saints Row 2 game which looks for libva.so.1 works when launched from Steam itself (I believe that since Steam adds /usr/lib32/steam-runtime/usr/lib/i386-linux-gnu to library prefix), it fails to find that library when launched from `steam-run`.
