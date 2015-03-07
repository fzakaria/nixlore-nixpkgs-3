From: "taktoa" <taktoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix for gtk-update-icon-cache hack
Date: Sat, 07 Mar 2015 23:26:52 +0000
Message-ID: <6703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6703
X-GitHub-Login: taktoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In nixos/modules/config/system-path.nix there is a line that explicitly updates the "hicolor" icon theme using gtk-update-icon-cache. Presumably this is undesirable for users of other icon themes, so I added a for loop that will update all themes in $out/share/icons. I don't quite know how to test if it works, though.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6703
base-commit: 0fd3db4ba1d1d6d3a6108970ef96b24853593414
