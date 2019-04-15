From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: azure-mgmt-* packages don't build
Date: Mon, 15 Apr 2019 14:14:35 +0000
Message-ID: <52547.c483269099@nixpkgs.nixlore.dev>
In-Reply-To: <52547@nixpkgs.nixlore.dev>
References: <52547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52547#issuecomment-483269099
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not convinced this is fixed in 19.03:

```
nix-build -E '(import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs-channels/archive/5c52b25283a6cccca443ffb7a358de6fe14b4a81.tar.gz") {}).pythonPackages.azure-mgmt-storage'

these derivations will be built:
  /nix/store/6vq212gk8fgg7nhdirz08yi4kxx1qgrd-python2.7-azure-mgmt-storage-3.1.1.drv
building '/nix/store/6vq212gk8fgg7nhdirz08yi4kxx1qgrd-python2.7-azure-mgmt-storage-3.1.1.drv'...
unpacking sources
unpacking source archive /nix/store/59g39l0hp98b0hvicad16fgx2rjfpcax-azure-mgmt-storage-3.1.1.zip
source root is azure-mgmt-storage-3.1.1
setting SOURCE_DATE_EPOCH to timestamp 1546468640 of file azure-mgmt-storage-3.1.1/setup.cfg
patching sources
configuring
sed: can't read azure/mgmt/storage/storagemanagement.py: No such file or directory
builder for '/nix/store/6vq212gk8fgg7nhdirz08yi4kxx1qgrd-python2.7-azure-mgmt-storage-3.1.1.drv' failed with exit code 2
error: build of '/nix/store/6vq212gk8fgg7nhdirz08yi4kxx1qgrd-python2.7-azure-mgmt-storage-3.1.1.drv' failed
```

5c52b25283a6cccca443ffb7a358de6fe14b4a81 is (as far as I can see) the latest 19.03 channel revision.
