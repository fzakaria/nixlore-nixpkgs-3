From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: azure-mgmt-* packages don't build
Date: Wed, 19 Dec 2018 22:36:20 +0000
Message-ID: <52547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52547
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've already worked through the update, but let's revert for now, because the newer `azure-mgmt-*` packages also break `nixops`.

cc @olcai @FRidh

### Steps to reproduce
```
$ nix-build <nixpkgs> -A pythonPackages.azure-mgmt-storage
...
configuring
sed: can't read azure/mgmt/storage/storagemanagement.py: No such file or directory
...
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52547
