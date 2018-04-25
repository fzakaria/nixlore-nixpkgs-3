From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Patchwork
Date: Wed, 25 Apr 2018 15:42:17 +0000
Message-ID: <35334.c384333895@nixpkgs.nixlore.dev>
In-Reply-To: <35334@nixpkgs.nixlore.dev>
References: <35334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35334#issuecomment-384333895
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that electron apps are (too) high hanging fruits for nixpkgs with the current amount of humans working on it.

I propose to loosen the sandbox model for such apps, meaning that you can run "npm install" / "yarn install" prior to the `buildPhase` in some `specialDepsPhase`.
That would drastically reduce the work needed for packaging electron apps. It will be similar to [writing PKGBUILDs for ArchLinux](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=ssb-patchwork).

Package output:

```
$ yaourt -Ql ssb-patchwork | cut -d '/' -f 1-4 | uniq
ssb-patchwork /opt/
ssb-patchwork /opt/ssb-patchwork/
ssb-patchwork /opt/ssb-patchwork/LICENSE
ssb-patchwork /opt/ssb-patchwork/README.md
ssb-patchwork /opt/ssb-patchwork/assets
ssb-patchwork /opt/ssb-patchwork/code-of-conduct.md
ssb-patchwork /opt/ssb-patchwork/contributing.md
ssb-patchwork /opt/ssb-patchwork/index.js
ssb-patchwork /opt/ssb-patchwork/lib
ssb-patchwork /opt/ssb-patchwork/locales
ssb-patchwork /opt/ssb-patchwork/main-window.js
ssb-patchwork /opt/ssb-patchwork/modules
ssb-patchwork /opt/ssb-patchwork/node_modules
ssb-patchwork /opt/ssb-patchwork/overrides
ssb-patchwork /opt/ssb-patchwork/package-lock.json
ssb-patchwork /opt/ssb-patchwork/package.json
ssb-patchwork /opt/ssb-patchwork/plugs
ssb-patchwork /opt/ssb-patchwork/sbot
ssb-patchwork /opt/ssb-patchwork/screenshot.jpg
ssb-patchwork /opt/ssb-patchwork/scripts
ssb-patchwork /opt/ssb-patchwork/server-process.js
ssb-patchwork /opt/ssb-patchwork/styles
ssb-patchwork /usr/
ssb-patchwork /usr/bin/
ssb-patchwork /usr/bin/ssb-patchwork
ssb-patchwork /usr/share/
ssb-patchwork /usr/share/applications
ssb-patchwork /usr/share/icons
```

All deps reside in `/opt/ssb-patchwork/node_modules`.

---

These packages would be second class with no guarantees.
Is there already some kind of `fetchScript = "npm install"` in nixpkgs?

:arrow_forward:  Apparently the alternative is to add 4000 line yarn lock files to nixpkgs.
