From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: add AppArmor PAM support
Date: Sun, 12 Apr 2015 20:29:50 +0000
Message-ID: <7344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7344
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enables attaching AppArmor profiles at the user/group level.

By itself, this doesn't do anything without the requisite AppArmor profiles. Also, it is optional
for now and so is mostly of interest to people who want to experiment with the feature.

I have verified that it is indeed safe to enable this, it only adds some minor printk spam. To
build an actual RBAC system you'd change session optional to required, but then it'd be possible
to lock yourself out of the machine ...

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7344
base-commit: 6a3b25dbd3e1f3a7257bc34e97d51254392484c2
