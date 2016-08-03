From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chromium: use --disable-setuid-sandbox by default
Date: Wed, 03 Aug 2016 17:04:10 +0000
Message-ID: <17485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17485
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix Chromium under grsecurity. See #17460.
###### Things done
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux

---

Closes #17460

When using grsecurity, chromium's setUID sandbox feature prevents
chromium from starting.

According to
https://chromium.googlesource.com/chromium/src/+/master/docs/linux_sandboxing.md#User-namespaces-sandbox
Chrome now uses namespace sandboxes: "The namespace sandbox aims to
replace the setuid sandbox. It has the advantage of not requiring a
setuid binary. It's based on (unprivileged) user namespaces in the Linux
kernel. It generally requires a kernel >= 3.10, although it may work
with 3.8 if certain patches are backported."

According to https://bugs.chromium.org/p/chromium/issues/detail?id=598454
"we should no longer need the setuid binary sandbox on most if not all
supported versions of desktop Linux. However, Chrome still checks for it
on startup and complains if it's not there. We should stop doing that."

According to
https://chromium.googlesource.com/chromium/src/+/master/docs/linux_suid_sandbox.md
"The Linux SUID sandbox is almost but not completely removed."

We conclude that is likely safe to --disable-setuid-sandbox until that
becomes the default in Chromium

FYI: does not trigger a Chromium rebuild

cc @joachifm @aszlig

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17485
base-commit: 70bf9314989b7714672f861b010bbfc824584ee7
