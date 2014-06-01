From: "third3ye" <third3ye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ati_unfree not working with Asus R9 280X
Date: Sun, 01 Jun 2014 15:19:57 +0000
Message-ID: <2803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2803
X-GitHub-Login: third3ye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Asus R9 280X is similar to the reference cards, with two distinct differences. The DirectCU II cooling solution and the DigiVRM power management system. I can run my box using videoDrivers = [ "ati" ], which for some reason loads fglrx (isn't it supposed to load glamoregl?) If I however try to boot using videoDrivers = [ "ati_unfree" ] the screen freezes once the greeter is being loaded. The journal does has some kernel failures that I am incapable of interpreting.

I'm not sure, but the proprietary drivers might be loaded with the ati drivers (rather than ati_unfree). However, this is refuted by the constant screen tearing I see when doing something so mundane as scrolling a web-page. That is NOT supposed to happen with the proprietary drivers, so I'm guessing that NixOS loads glamouregl as fglrx? Again: I have no idea.

journalctl log:
https://gist.github.com/third3ye/a7c9beaa75673c7b8d37

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2803
