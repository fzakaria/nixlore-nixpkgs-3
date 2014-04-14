From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Investigate building parallel gcc for stdenv bootstrap
Date: Mon, 14 Apr 2014 08:25:54 +0000
Message-ID: <2251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2251
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS stdenv boostrap is slow due to building a profiledbootstrap gcc in serial.

There is a gcc bug where the wrong bootstrap compiler is used in the standard 3-stage bootstrap process.  This should hopefully be fixed in a new gcc release.

http://gcc.gnu.org/bugzilla/show_bug.cgi?id=59528

Another option is to look at using a 4-stage bootstrap.  I could not get a clear answer on whether a 4-stage bootstrap works with profile feedback.  It should be much faster to build a parallel 4-stage bootstrap than a serial 3-stage bootstrap.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2251
