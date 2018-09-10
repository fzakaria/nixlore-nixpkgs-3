From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: sound: warn about changes to defaults
Date: Mon, 10 Sep 2018 17:44:10 +0000
Message-ID: <46490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46490
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I still think that change needs to be reverted, but if there's no will for that let's at the very least warn users about the problem that change introduced. Without this most ALSA users switching from releases before 18.03 will get sound, but won't get ALSA state save/restore. That would be very confusing.

All modules and tests that want to be completely headless disable this option explicitly. I.e. you won't see this warning unless you are affected.

###### Things done

- [X] Tested to work as expected.

Please backport to 18.09.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46490
base-commit: 14f57b1e64d4a91d4acf147bec1c4b94606408a9
