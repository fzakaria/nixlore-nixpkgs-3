From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] atftp: new expression for version 0.7.1
Date: Sun, 24 Aug 2014 12:32:29 +0000
Message-ID: <3757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3757
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discovered the atftpd built by the old expression failed at runtime because it needs to be linked with `libgcc_s.so`. I couldn't get the old expression to accept `NIX_LDFLAGS="-lgcc_s"`, so I wrote a new one. I also noticed that a newer version is available. I did not apply the Debian patch to this version because I don't know if that would be appropriate (Debian hasn't update to 0.7.1). atftp and atftpd run fine without the patch.

@7c6f434c I think you were the original maintainer. Are you still interested in maintaining atftp?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3757
base-commit: e7b2e13ff4205ece1a4c5655c8bb101b694cb63b
