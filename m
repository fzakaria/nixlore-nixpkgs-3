From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openvpn: fix pkcs11 helper
Date: Mon, 20 May 2019 08:53:34 +0000
Message-ID: <61739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61739
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The current version of openvpn has a regression: If a yubi-key is used for the openvpn the helper script hangs forever and a connection can't be established. A fix for upstream is coming, in the meantime I would suggest to use the debian patch.

https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=772812
https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=900805
https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=907452

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61739
base-commit: b8e578d595e3a2bd1ace38f009be25fded22ed2a
