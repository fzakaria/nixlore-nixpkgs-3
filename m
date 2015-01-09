From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fusermount suid wrapper not in PATH in builds
Date: Fri, 09 Jan 2015 06:13:09 +0000
Message-ID: <5654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5654
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to package the tup build system, which uses FUSE to hook filesystem accesses. My current efforts are at https://github.com/Ralith/nixpkgs/tree/tup .

After bootstrapping, the tup build process invokes the bootstrapped binary to do a complete build of itself. As per its normal operation, it attempts to mount a FUSE filesystem. Since fusermount is not suid, this is impossible, and the build fails.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5654
