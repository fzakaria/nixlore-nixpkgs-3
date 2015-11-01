From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darwin: python: sphinx build fails for python 3.4
Date: Sun, 01 Nov 2015 03:11:58 +0000
Message-ID: <10770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10770
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building python34Packages.sphinx fail in darwin sandbox,
because `setlocale` call required for passing all tests fail, possibly to checking impure locale paths:

1.11.2015 5.02.42,000 kernel[0]: Sandbox: python3.5m(67569) deny(1) file-read-metadata /usr/share/locale/en_US.UTF-8/LC_COLLATE
1.11.2015 5.02.42,000 kernel[0]: Sandbox: python3.5m(67569) deny(1) file-read-metadata /usr/share/locale/en_US.UTF-8/LC_CTYPE

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10770
