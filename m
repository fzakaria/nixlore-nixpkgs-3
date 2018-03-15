From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glibc: Strip bonus libraries
Date: Thu, 15 Mar 2018 02:28:00 +0000
Message-ID: <37056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37056
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glibc currently includes `libiconv` and `libiintl` from `gettext`. This is a constant thorn in our side because (all?) other libcs do not. This creates conditional soup everywhere for Darwin (and `linux-musl`, and other `unix`), and generally lures Linux software into being less portable than intended. We should build glibc without them to the extent that is permitted; I bet we could even get another distribution to follow suit!

 Prerequisites:
 - #36948: No libgcc thrown in with glibc
 - #37012: Always depend on gettext and libiconv

--------

CC @matthewbauer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37056
