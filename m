From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postfix 2.8.x is out of support since Feb/2015
Date: Mon, 06 Apr 2015 08:18:11 +0000
Message-ID: <7205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7205
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Postfix 2.8.x is out of support since Feb/2015. And the latest patchlevel 20. However current postfix patchlevel is far not the latest, it is 12.
http://cdn.postfix.johnriley.me/mirrors/postfix-release/index.html

I think we should make postfix 2.11.x the default in stable release-14.12 merging this commit 9b50ef3c69b60c95625feeb4cd4e7ae9947e6605

This commit also makes postfix "SDD-friendly":
http://postfix.cs.utah.edu/source/official/postfix-2.10.0.RELEASE_NOTES

```
[Feature 20120924] the default master.cf file now uses "unix" instead
of "fifo" for the pickup and qmgr services. This avoids periodic
disk drive spin-up.
```

I have applied this commit on my personal server where I'm running my own email services for 2+ years, no impact.

**TOFIX**
One thing that has to be changed is `recipientDelimiter` to be switched to `recipient_delimiter` in `nixos/modules/services/mail/postfix.nix` at the `mainCf` section.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7205
