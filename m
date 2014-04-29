From: "klao" <klao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tzdata: use symlinks instead of hardlinks
Date: Tue, 29 Apr 2014 14:23:56 +0000
Message-ID: <2446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2446
X-GitHub-Login: klao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hard links are not handled by nar, so installing from binary cache
unnecessarily duplicates data. Also, it's more common to use symlinks for the
tzdata package in other distributions.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2446
base-commit: dc224baba1f04495b23b17dbf7c75abf7f58ba1d
