From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LDAP test is broken in master and 19.03
Date: Sun, 17 Mar 2019 09:28:06 +0000
Message-ID: <57783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57783
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The culprit appears to be the addition of `RuntimeDirectory = [ "nslcd" ];` for the nslcd service from #53762.


### Steps to reproduce
`nix-build nixos/release.nix -A tests.ldap --arg supportedSystems '[ "x86_64-linux" ]'`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57783
