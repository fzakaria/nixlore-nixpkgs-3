From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Darwin `strip` is evil and can modify files even if they aren't valid Mach-O
Date: Tue, 07 Feb 2017 15:00:07 +0000
Message-ID: <22520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22520
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just spent some time tracking down a super weird bug because the standard `fixupPhase` was corrupting a .class file. Turns out that if you run `strip -S` in `cctools` against a .class file, it'll complain that it's not a valid Mach-O file but flip the endianness of the magic number at the start of the file anyway, thus making it an invalid Java class file.

This will hurt us if we ever package things that contain raw class files not in jars.

Mostly leaving this as a reminder for myself to fix, but if someone else wants to look into it, please do!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22520
