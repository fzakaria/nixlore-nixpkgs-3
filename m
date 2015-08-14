From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] keepass: improvements
Date: Fri, 14 Aug 2015 12:29:20 +0000
Message-ID: <9249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9249
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`*.desktop` file now:
-  Refers to an icon.
-  Is placed in the proper category (based on comparison with `keepassx2`.
-  Has proper mime type (also based on comparison).

Also, now use `icoutils` to extract icons from the application ressouces
and transform them from `*.ico` to `*.png`. Created and used a generic
script that has the ability to move the extracted `*.png` to their
appropriate standard freedesktop location.

Tested this on nixos. `keepass` now has a icon and is categorized
in the same bin as `keepassx2`. The program still execute and
function prefectly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9249
base-commit: dfbf0b27a453d2365c5750074d124014d7066d77
