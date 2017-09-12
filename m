From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update GNU Emacs to version 25.3 to fix a serious security vulnerability
Date: Tue, 12 Sep 2017 21:06:48 +0000
Message-ID: <29287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29287
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

GNU Emacs versions 19.29 through 25.2 are affected by an arbitrary code execution vulnerability when using `enriched-mode` (enabled automatically for files with header `Content-Type: text/enriched`).

Full details about the bug are available at

https://debbugs.gnu.org/cgi/bugreport.cgi?bug=28350

It seems that a CVE has not (yet?) been assigned to this vulnerability (http://seclists.org/oss-sec/2017/q3/422).

GNU Emacs 25.3 has just been released (11 Sept 2017) to fix the security bug.

The release announcement is available at

https://lists.gnu.org/archive/html/info-gnu/2017-09/msg00006.html

Please update nixpkgs to GNU Emacs 25.3

### Steps to reproduce

```shell
$ nix-channel --list
nixpkgs https://nixos.org/channels/nixpkgs-unstable
$ nix-channel --update
$ nix-env -qaPs emacs
--S  nixpkgs.emacs  emacs-25.2
```

## Technical details

N/A

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29287
