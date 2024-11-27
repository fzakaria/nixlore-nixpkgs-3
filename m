From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling persistent user instance systemd
Date: Wed, 27 Nov 2024 13:12:13 +0000
Message-ID: <3702.c2503846184@nixpkgs.nixlore.dev>
In-Reply-To: <3702@nixpkgs.nixlore.dev>
References: <3702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3702#issuecomment-2503846184
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dschrempf Thank you! `systemd.user.startServices` was indeed the missing link! Even though I'm using impermanence, I didn't have to persist those two directories.

@ppenguin On my laptops, user timers and users services are autostarting and working perfectly, without `linger` and `startServices`. It sounds like your login method doesn't start the systemd user session. For some methods you need to enable this explicitly.
