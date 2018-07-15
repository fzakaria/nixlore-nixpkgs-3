From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VLC media player 2.2.8 Vulnerable to Arbitrary Code Execution (CVE-2018-11529)
Date: Sun, 15 Jul 2018 19:30:39 +0000
Message-ID: <43307.c405112593@nixpkgs.nixlore.dev>
In-Reply-To: <43307@nixpkgs.nixlore.dev>
References: <43307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43307#issuecomment-405112593
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple of questions:

- `vlc` on master builds with Qt5 by default, while the 18.03 branch does not. Backporting master, I have kept the Qt5 default which builds just fine. Let me know if you have any objections to this
- I also backported `libsForQt5.phonon-backend-vlc` (`0.9.0 -> 0.10.1`) in the same commit as the older version would not build. I hope this is not a problem, however I am not sure how I can put this in the commit message (unless something like `vlc 2.2.2 -> 3.0.3; libsForQt5.phonon-backend-vlc 0.9.0 -> 0.10.1`) is an acceptable solution. (I could also have 2 commits, but I think they'd have to be built together anyway).

Thanks
