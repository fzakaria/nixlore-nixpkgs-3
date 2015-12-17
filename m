From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] chroot-user: don't create new user namespace if we are root
Date: Thu, 17 Dec 2015 11:40:05 +0000
Message-ID: <11779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11779
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it possible to have full `root` rights within an FHS sandbox (if you are getting into it as `root`), and to drop them later if desired. This somewhat lowers security of the sandbox:
1. Temporary roots are now 0755 instead of 0700.
2. If you are root, user namespace is not created automatically.

That said, privileges drop was never the aim of `chroot-user` -- we try to drop as _small_ as possible. However I want to warn people who might be using it of those changes and leave this for discussion for some time.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11779
base-commit: adb2b803b9e7090f9b9c12781bfb0ad557c8c7a2
