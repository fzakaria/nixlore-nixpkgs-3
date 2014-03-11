From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kdevelop: Update to 4.6.
Date: Tue, 11 Mar 2014 17:41:10 +0000
Message-ID: <1920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1920
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates KDevelop and KDevPlatform to the latest versions.

To get it to run, the following is (and has been) required:
- Either install this and all KDE dependencies to user environment, or add this to configuration:

```
environment.pathsToLink = ["/share/apps" "/share/kde4"];
```
- Make sure `pkgs.kde4.kdelibs` is installed either in user or system environment (e.g. add it to `environment.systemPackages`). This is needed to get `kbuildsycoca4` in PATH.
- Run `kbuildsycoca4` once in user session (or re-login).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1920
base-commit: 28437226ae04092531ea75dea01b708944dfbbeb
