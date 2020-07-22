From: "hwertz" <hwertz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning: unable to download: HTTP error 200 (curl error: Timeout was reached);
Date: Wed, 22 Jul 2020 20:20:52 +0000
Message-ID: <65015.c662675716@nixpkgs.nixlore.dev>
In-Reply-To: <65015@nixpkgs.nixlore.dev>
References: <65015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65015#issuecomment-662675716
X-GitHub-Login: hwertz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have seen an error just like this; if I ran (I might have this backwards...) a "nix-shell" that was downloading larger NAR.xz items (copying ... into /nix/store/....) it'd show that xz exited with error 10; if I installed something with "nix-env -i" I got a HTTP error 200 (curl error: Timeout was reached).

Long story short, in ~/.config/nix/nix.conf I put "stalled-download-timeout = 99999999" (just an arbitrarily large number).   I guess you can put this into /etc/nix/nix.conf if you prefer.  PROBLEM FIXED!!!

Looks like default is 300, and it does sound fine to have a download abort if it's stalled for 5 minutes.  But for whatever reason it's not... Anyway... I found the code and in essence curl  "-Y" (--speed-limit) is set to "1" (byte per second), "-y" (--speed-time) is set to 300 (or whatever stalled-download-timeout is set to).  Sounds fair enough.  BUT, "nar.xz" are not downloaded then installed, they are downloaded into some kind of pipe, which (when it's extracting a bunch of tiny files) DOES cause the download to stall for a while.  I don't think it's stalling for 5 minutes... but whatever, disabling this timeout fixes it.  Cheers!
