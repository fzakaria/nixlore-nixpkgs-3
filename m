From: "thespacepanda" <thespacepanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rxvt_unicode should have a dependency on rxvt_unicode.terminfo
Date: Sun, 10 May 2015 11:35:59 +0000
Message-ID: <7787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7787
X-GitHub-Login: thespacepanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After adding rxvt_unicode to environment.systemPackages, many terminal applications refuse to open in urxvt unless the value for TERM is modified by the user, as referenced in [this](https://github.com/NixOS/nixpkgs/issues/4768) issue. Adding rxvt_unicode.terminfo fixes this issue, but it is not obvious and may confuse new users. I suggest that rxvt_unicode should imply the installation of rxvt_unicode.terminfo; if there are those who (for what ever reason) wish to install urxvt without the accompanying terminfo, we could possibly have another package that provides that functionality.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7787
