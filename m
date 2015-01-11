From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fontforge needs libpng at runtime
Date: Sun, 11 Jan 2015 21:55:48 +0000
Message-ID: <5716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5716
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a font is opened in fontforge or fontimage from the package fontforce, this message is shown:
   libpng: libpng.so.2: cannot open shared object file: No such file or directory
Try e.g.:
   fontimage -o test.png DejaVuSans.ttf
fontforge is a dynamic executable but it does not link to libpng.so.2 but loads it on demand.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5716
