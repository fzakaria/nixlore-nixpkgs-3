From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grsec fix kernel version
Date: Mon, 31 Jul 2017 15:58:09 +0000
Message-ID: <25743.c319113908@nixpkgs.nixlore.dev>
In-Reply-To: <25743@nixpkgs.nixlore.dev>
References: <25743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25743#issuecomment-319113908
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After fiddling with the computer, it decided to work.

$ uname -a
Linux hostname 4.9.40-unofficial+grsec #1-NixOS SMP Thu Jan 1 00:00:01 UTC 1970 x86_64 GNU/Linux
$ journalctl -k -f
-- Logs begin at Fri 2017-04-21 07:05:08 +03. --
Jul 31 18:52:02 hostname kernel: grsec: denied read of sensitive /proc/pid/maps entry via fd passed across exec by /nix/store/q1idzrdisw0ikqi4kvv7rlz8930kxkhl-firefox-unwrapped-54.0.1/lib/firefox-54.0.1/firefox[Web Content:1554] uid/euid:1000/1000 gid/egid:100/100, parent /nix/store/q1idzrdisw0ikqi4kvv7rlz8930kxkhl-firefox-unwrapped-54.0.1/lib/firefox-54.0.1/firefox[Gecko_IOThread:1375] uid/euid:1000/1000 gid/egid:100/100
Jul 31 18:52:02 hostname kernel: grsec: more alerts, logging disabled for 10 seconds

If #25208 is fixed, I'll be very happy. It takes ages to compile. 

What should we do now, revive? 
I propose the name "batonsecurity" in case of revival.
