From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixosTests.ec2: Don't work
Date: Wed, 08 Jan 2020 12:29:37 +0000
Message-ID: <77312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77312
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

On current master (d1dbdf0bf4b75a69e4f10b945a3007ce61df3af8), the ec2 tests don't work:

```bash
$ nix-build nixos/tests/ec2.nix -A boot-ec2-nixops
these derivations will be built:
  /nix/store/9zcj12rf3gn5rd5gqc8rxrjwr88z478d-vm-test-run-ec2-nixops-userdata.drv
building '/nix/store/9zcj12rf3gn5rd5gqc8rxrjwr88z478d-vm-test-run-ec2-nixops-userdata.drv'...
running the VM test script
qemu-img: /build/vm-state-machine/machine.qcow2: Could not open '/nix/store/lc9kyzigsdjqa4nds97mc3r6za5zbdci-nixos-amazon-image-20.03.git.d1dbdf0-x86_64-linux/nixos.qcow2': No such file or directory
Could not open backing image to determine size.
error: Died at (eval 19) line 4.
(0.01 seconds)
Died at (eval 19) line 4.
cleaning up
(0.00 seconds)
builder for '/nix/store/9zcj12rf3gn5rd5gqc8rxrjwr88z478d-vm-test-run-ec2-nixops-userdata.drv' failed with exit code 25
error: build of '/nix/store/9zcj12rf3gn5rd5gqc8rxrjwr88z478d-vm-test-run-ec2-nixops-userdata.drv' failed
```

```bash
$ nix-build nixos/tests/ec2.nix -A boot-ec2-config
these derivations will be built:
  /nix/store/l2banddk4cvv1lk8bzzvd3if3f6czqhn-vm-test-run-ec2-config-userdata.drv
building '/nix/store/l2banddk4cvv1lk8bzzvd3if3f6czqhn-vm-test-run-ec2-config-userdata.drv'...
running the VM test script
qemu-img: /build/vm-state-machine/machine.qcow2: Could not open '/nix/store/lc9kyzigsdjqa4nds97mc3r6za5zbdci-nixos-amazon-image-20.03.git.d1dbdf0-x86_64-linux/nixos.qcow2': No such file or directory
Could not open backing image to determine size.
error: Died at (eval 19) line 4.
(0.01 seconds)
Died at (eval 19) line 4.
cleaning up
(0.00 seconds)
builder for '/nix/store/l2banddk4cvv1lk8bzzvd3if3f6czqhn-vm-test-run-ec2-config-userdata.drv' failed with exit code 25
error: build of '/nix/store/l2banddk4cvv1lk8bzzvd3if3f6czqhn-vm-test-run-ec2-config-userdata.drv' failed
```

**Expected behavior**

They should work in order to be portable to python, see #72828

CCing contributors who wrote/touched this code: @copumpkin @nlewo

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77312
