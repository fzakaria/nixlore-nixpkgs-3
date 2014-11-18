From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sane: fix multifunctional devices rights conflict with cups
Date: Tue, 18 Nov 2014 14:55:10 +0000
Message-ID: <5036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5036
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another part of https://github.com/NixOS/nixpkgs/pull/4857 -- this makes MFDs work both with cups and sane. Without this they were being assigned to 'scanner' group, which prevented CUPS from working with them at all. This is how it's fixed on Arch Linux IIRC. Tested.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5036
base-commit: f9432af1e26b200487d77c809336ef8ca3d1c9c0
