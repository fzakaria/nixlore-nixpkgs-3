From: "memberbetty" <memberbetty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Slack depends on wget
Date: Mon, 25 Mar 2019 15:35:13 +0000
Message-ID: <58274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58274
X-GitHub-Login: memberbetty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Slack misses dependency `wget` (it also seems to reference an absolute path, which might have to be patched out depending on how Slack works internally).

### Steps to reproduce
First make it crash:

> /run/current-system/sw/bin/slack
> (electron) 'app.makeSingleInstance(cb)' is deprecated. Use 'app.requestSingleInstanceLock() and app.on('second-instance', cb)' instead.
> Creating Slack Application
> Cannot upload crash dump: cannot exec /usr/bin/wget
> Failed to get crash dump id.
> Report Id:
> Segmentation fault

Observe there is a dependency on `wget`. Also check that default.nix in the slack Nix expression does not contain `wget`.

## Technical details

Applies to all versions of nixpkgs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58274
