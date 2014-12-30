From: "oconnorr" <oconnorr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] GCE updates to ntp server and to fetch all ssh keys
Date: Tue, 30 Dec 2014 22:19:42 +0000
Message-ID: <5515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5515
X-GitHub-Login: oconnorr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this GCE image on my account and it seems to work and it should be backwards compatible in the sense that if the metadata server only provides ecdsa host private and public keys then the ecdsa private key is downloaded and used.  The public key on the metadata server will be ignored as this patch will regenerated the public key directly from the private key instead.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5515
base-commit: b63caa13b3da56df09a0b33813f9cd5bb3eecd86
