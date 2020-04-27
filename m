From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't set default browser in Plasma 5 (possible general problem with mimetypes)
Date: Mon, 27 Apr 2020 17:08:48 +0000
Message-ID: <86137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86137
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
It's been brought to me attention that in the plasma graphical iso, the nixos-manual desktop file opens in Kate by default https://github.com/NixOS/nixpkgs/issues/86095.
Manually going to the application settings and setting Firefox as the default doesn't change this. The nixos-manual script does the following to open it in the proper application in any DE
https://github.com/NixOS/nixpkgs/blob/98481cfdfa4259be55afbb469fea5a171cd5a083/nixos/modules/misc/documentation.nix#L54

Running `xdg-open $the_manual_html_file` on any html file default opens it in Kate.
I examined the mimeinfo.cache in /run/current-system/sw/share/mimeinfo.cache, and it is associated to open html files in Firefox.

Other issues that I believe are duplicates https://github.com/NixOS/nixpkgs/issues/66965 https://github.com/NixOS/nixpkgs/issues/85484

**To Reproduce**
Steps to reproduce the behavior:
1. Get an html and a system with firefox installed
2. xdg-open the file
3. Watch it open in kate

**Expected behavior**
The html file would open in Firefox, the correctly associated app.

**Notify maintainers**
cc @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86137
