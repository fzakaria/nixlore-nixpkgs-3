From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodePackages: automatic regeneration is hard to audit
Date: Thu, 30 May 2019 05:19:00 +0000
Message-ID: <62243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62243
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the nodePacakges is regenerated, like in https://github.com/NixOS/nixpkgs/pull/62221, it is hard to determine if the changes are okay. My main concern at this point is the file contains many fetchurl URLs linking to https://registry.npmjs.org/. What if one of them points at some malicious place instead?

I think it would be better if this node-packages file just contained the sha512 hash, because the fetchurl portion can be refactored into one function that transforms the attrset, adding in the fetchurl part.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62243
