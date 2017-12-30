From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mesonConfigurePhase fails when build file exists
Date: Sat, 30 Dec 2017 01:58:12 +0000
Message-ID: <33195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33195
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the source contains a `build` file like [mediaplayer GNOME Shell extension](https://github.com/NixOS/nixpkgs/pull/33180), the following error is displayed:

```
Error during basic setup:

build is not a directory
```

We could use a tempdir like [triton does](https://github.com/triton/triton/blob/3159432934b9535b708a008740653ba42afd7291/pkgs/all-pkgs/m/meson/setup-hook.sh#L16).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33195
