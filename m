From: "sandrotosi" <sandrotosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] puddletag: 2.5.0 -> 3.0.0b1
Date: Thu, 24 Dec 2026 17:33:25 +0000
Message-ID: <602353.c8041184896@nixpkgs.nixlore.dev>
In-Reply-To: <602353@nixpkgs.nixlore.dev>
References: <602353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602353#issuecomment-8041184896
X-GitHub-Login: sandrotosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

puddletag 3.0.0 final is out. What changes for the package:
- PyQt6 with QtSvg replaces PyQt5, and Python 3.14 or newer is needed.
- Dependencies are now mutagen, pyacoustid, pyparsing, pyqt6, send2trash (new) and unidecode. configobj, levenshtein, lxml and rapidfuzz are no longer used.
- send2trash 1.8.2 or later should be enough, although `requirements.in` says 2.2.0.
- `setup.py` now installs the icon under `share/icons/hicolor` itself.
- AcoustID lookups run Chromaprint's `fpcalc`, from `PATH` or the `FPCALC` variable.
