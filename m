From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] patch-headers: Add fixup hook
Date: Mon, 04 May 2015 03:38:10 +0000
Message-ID: <7681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7681
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch is the first step in removing some of the propagatedBuildInputs hacks needed for some applications which depend on headers but don't list them in their package config, or are not detected through the package config interface.

This patch adds a hook which resolves all includes within c / c++ header files to their absolute paths and substitutes them into the original headers. This should mimic the behavior of cpp -I / -isystem in the behavior of resolution. It also respects the distinction between system includes and system + cwd includes (#include <> vs #include "").

Eg. If we are building libvorbis and we have $out/include/codec.h which contains "#include <ogg/ogg.h>" this would resolve that to ${libogg}/include/ogg/ogg.h and replace the include with "#include \"/nix/store/xxxxxxxxxxxxxxxxxx-libogg-1.3.2/include/ogg/ogg.h\"".

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7681
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
