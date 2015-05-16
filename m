From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openal to openalSoft conversion
Date: Sat, 16 May 2015 02:09:32 +0000
Message-ID: <7854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7854
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openalSoft is a drop in replacement for openal from creative labs.

since openalSoft does support backends as pulseaudio and also because it has the more active user/developer base we should make it the default.

<pre>
# openalSoft is 100% ABI compatible to openalLegacy and should be a default
openal = openalSoft;
openalLegacy = callPackage ../development/libraries/openal { };
openalSoft = callPackage ../development/libraries/openal-soft { };
</pre>

if programs/libraries still require openal from createive labs, just use:
openalLegacy

i've tested spring/fakenes and scorched3d (won't build but not because of openalSoft). also codehero tested with minetest where it works.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7854
base-commit: 484a7be8441857a28df37abfa12c8f62c0d3b8a6
