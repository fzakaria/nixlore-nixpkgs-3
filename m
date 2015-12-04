From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Problems with desktop environments copying .desktop files
Date: Fri, 04 Dec 2015 20:26:15 +0000
Message-ID: <11471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11471
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some desktop environments will copy a .desktop file to a local directory when the user transfers a shortcut to some place, for example to the desktop, to the panel or to the favorites. This happens with both KDE4 and Xfce. While the shortcuts which refer to the program by name only will be okay, those which specify the absolute path to the executable will still refer to the old application and will be broken when a GC deletes the old application.

Ideally the system would establish some kind of reference when transferring the shortcut, rather than create a literal copy of the .desktop file.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11471
