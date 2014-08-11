From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix default icon location in 'wrapFirefox'
Date: Mon, 11 Aug 2014 08:36:30 +0000
Message-ID: <3536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3536
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request probably fixes #2897

_/nix/store/3r83139gsh0qqifv9x7x1fq7h2maxyhg-firefox-with-plugins-31.0/share/applications/firefox.desktop:_

```
[Desktop Entry]
Type=Application
Exec=firefox %U
Icon=/nix/store/7yrxr3yd4c3vgx48c89xi20hybcmdy6n-firefox-31.0/lib/firefox-31.0/icons/mozicon128.png
[...]
```

The icon path doesn't exist. Instead, this is the correct path:

```
/nix/store/7yrxr3yd4c3vgx48c89xi20hybcmdy6n-firefox-31.0/lib/firefox-31.0/browser/icons/mozicon128.png
```

However, I could not test the new firefoxWrapper package because I can't build the new one. The hash of the build inputs are the same, so calling `nix-build $NIXREPO -A firefoxWrapper` use the build cache. Is there a way to force a rebuild? or is this a "bug" ?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3536
base-commit: cb446271beab6bc0cd8bd0af761075db9cf743c3
