From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Blocky fonts in Chromium when the xorg adobe fonts are installed
Date: Sat, 05 Jul 2014 12:48:21 +0000
Message-ID: <3187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3187
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be an upstream bug in Chromium triggered by Helvetica. There are some reports that it should have been fixed in 34, but I can easily reproduce in 35:

Install Helvetica:
`font.fonts = [ pkgs.xorg.fontadobe75dpi ];`

Rebuild and open chromium on a page that uses Helvetica e.g. http://vimeo.com/ondemand/internetsownboymovie

There are some potential workarounds mentioned here:
http://superuser.com/questions/726132/chrome-33-shows-ugly-blocky-pixelated-fonts-in-linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3187
