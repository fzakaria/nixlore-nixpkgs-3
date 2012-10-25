From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Rolled back xf86-video-ati to 6.14.4.
Date: Thu, 25 Oct 2012 18:23:42 +0000
Message-ID: <175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/163 .

6.14.6 requires a newer version of libdrm, which in turn requires a newer
version of mesa.  I cheated and edited the generated default.nix file instead of
re-generating it, since generate-expr-from-tarballs.pl complained of a collision
between two tarballs providing different versions of xorg-server.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/175
base-commit: 989a9f86361e3cd5907634f078f0e65cd110117d
