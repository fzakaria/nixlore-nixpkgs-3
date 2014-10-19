From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add "rpmextract" script and use it
Date: Sun, 19 Oct 2014 23:23:38 +0000
Message-ID: <4596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4596
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In Arch Linux there is a tiny tool called "rpmextract" which basically just calls rpm2cpio and cpio -d. It, however, saves a lot of time when working with rpm archives (standalone and while packaging smth) and helps a person who doesn't know anything about rpm to just "extract" it (it helped me, at least ^_^).
I've reimplemented this little tool (it lives as a script in Arch Linux packages, and so tiny there's no sense in using it from there) and replaced most uses of rpm+cpio with it. There are also some uses in build-support, but I omitted them for now.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4596
base-commit: 71c34a45e18daa0d09b471fa616613ce6ec2c397
