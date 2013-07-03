From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fixes two issues via patches to get knetwork compiling
Date: Wed, 03 Jul 2013 14:36:27 +0000
Message-ID: <709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/709
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## kopete-4.10.4-kopete-linphonemediaengine.patch

patch copied from here:
  https://bugs.kde.org/show_bug.cgi?id=318825
## kopete-4.10.4-kopete-stun.patch

  when compiling kopete/protocols/jabber/googletalk/libjingle/talk/session/phone/channelmanager.cc
  it would produce this error:

  kopete/protocols/jabber/googletalk/libjingle/talk/p2p/base/stunrequest.h:91:9: error: ‘StunMessageType’ does not name a type

  problem:
    this is cased by a cyclic use of stun.h, stunrequest.h and channelmanager.cc with the outcome,
    that kdenetwork couldn't be compiled since kopete fails to build.

  solution:
    move the StunMessageType enum into its own #ifndef

---
GitHub: https://github.com/NixOS/nixpkgs/pull/709
base-commit: 074acec50bf58c4fed0fd5fe8ebeb1a341271e23
