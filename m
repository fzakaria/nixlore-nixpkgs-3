From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add mozc, a Japanese input method from Google.
Date: Tue, 31 Mar 2015 07:36:19 +0000
Message-ID: <7104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7104
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ibus integration works for me with:

```
  programs.ibus.enable = true;
  programs.ibus.plugins = [ pkgs.mozc ];
```

Upstream mozc is composed of several source repositories and uses `gclient` to manage them, there seem to be no real source releases at the moment; so I used the source distribution from debian instead.  We could also fetch the source repositories directly, see for example the [archlinux PKGBUILD](https://aur.archlinux.org/packages/mo/mozc/PKGBUILD).

The installation script is also taken from the PKGBUILD.  Again, there does not seem to be any official installation method.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7104
base-commit: e3ed4b590b0f867a430c13ea92dd496a595ba78e
