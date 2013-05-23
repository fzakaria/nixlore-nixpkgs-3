From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Default builder fixes
Date: Thu, 23 May 2013 16:11:41 +0000
Message-ID: <554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested just on a few packages. It seems fine.

A slight change in semantics is that now in multiple-output derivations all results get the propagated buildinputs and similar, not only $out. It seemed fine to me, also it seems cleaner that the whole fixupPhase is run on all outputs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/554
base-commit: 728e305205a6b412740f07c4736b9e8058c1160c
