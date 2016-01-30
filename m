From: "capicue" <capicue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nodejs: fix Darwin build
Date: Sat, 30 Jan 2016 02:33:17 +0000
Message-ID: <12688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12688
X-GitHub-Login: capicue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #12592

A patch that no longer applied correctly was taken out as the result of #12305. It turns out that the patch is needed to prevent the install from trying to use Xcode. This change adds the patch back in and updates it to apply correctly.

I was able to install all versions successfully after this change. (v0_10, v4 and v5)

cc @goibhniu, @havvy 

---
- Add no-xcode patch back into node v5. Reverts some of
  5cb1e43fd6eb7f87c9b17e9dc6d1a92ae7c360a4
- Fix patch to apply correctly
- Remove pkg-libpath patch from v4 (it was already removed from v5)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12688
base-commit: f272c1cbb66af242b80d17ffef3282fd15cc12ac
