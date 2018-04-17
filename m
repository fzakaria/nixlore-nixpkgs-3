From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Clarify installation steps w.r.t. disk partitions
Date: Tue, 17 Apr 2018 12:39:02 +0000
Message-ID: <39066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39066
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The steps in the manual don't work if typed exactly as described.

###### Things done

* mkfs.fat needs `-n` to set a partition label, not `-L`.
* Create /mnt/boot before mounting.
* Leave out detailed LVM example. Advanced users already how to create LVs, while it might be detracting for novices.

Fixes #38674

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39066
base-commit: d3c5aa50f8a975a98d7efae821ae10280b3d18b5
