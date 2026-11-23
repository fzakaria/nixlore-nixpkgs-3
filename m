From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.12.3 -> 2.13.1
Date: Mon, 23 Nov 2026 14:10:22 +0000
Message-ID: <590575.c7103589317@nixpkgs.nixlore.dev>
In-Reply-To: <590575@nixpkgs.nixlore.dev>
References: <590575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590575#issuecomment-7103589317
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261123141022.STk9o0PsU9O_zBmVo6GFbjmJ2n8W797n5QST_48yMAI@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 590575 --tests`
Commit: `8dccb5fef88aa891d34c5f0144c880e228d7ad1c`

---
### `x86_64-linux`

  ⏩ 3 packages marked as broken and skipped:

- nixos-install-tools.tests.nixos-tests.bcachefsEncryptedRcKernel
- nixos-install-tools.tests.nixos-tests.switchToByAttr
- nixos-install-tools.tests.nixos-tests.switchFromByAttrToFlake

  ⏩ 44 packages blacklisted:

- nixos-install-tools
- nixos-install-tools.tests.nixos-install-help
- nixos-install-tools.tests.nixos-tests.bcachefsEncrypted
- nixos-install-tools.tests.nixos-tests.bcache
- nixos-install-tools.tests.nixos-tests.bcachefsEncryptedLatestKernel
- nixos-install-tools.tests.nixos-tests.bcachefsSimple
- nixos-install-tools.tests.nixos-tests.bcachefsMulti
- nixos-install-tools.tests.nixos-tests.btrfsSubvolDefault
- nixos-install-tools.tests.nixos-tests.btrfsSimple
- nixos-install-tools.tests.nixos-tests.btrfsSubvols
- nixos-install-tools.tests.nixos-tests.clevisBcachefs
- nixos-install-tools.tests.nixos-tests.btrfsSubvolEscape
- nixos-install-tools.tests.nixos-tests.clevisLuksAskpassFallback
- nixos-install-tools.tests.nixos-tests.clevisLuksFallback
- nixos-install-tools.tests.nixos-tests.clevisLuksAskpass
- nixos-install-tools.tests.nixos-tests.clevisBcachefsFallback
- nixos-install-tools.tests.nixos-tests.clevisLuks
- nixos-install-tools.tests.nixos-tests.clevisZfs
- nixos-install-tools.tests.nixos-tests.encryptedFSWithKeyfile
- nixos-install-tools.tests.nixos-tests.fullDiskEncryption
- nixos-install-tools.tests.nixos-tests.clevisZfsFallback
- nixos-install-tools.tests.nixos-tests.clevisZfsParentDataset
- nixos-install-tools.tests.nixos-tests.clevisZfsParentDatasetFallback
- nixos-install-tools.tests.nixos-tests.gptAutoRoot
- nixos-install-tools.tests.nixos-tests.grubCryptodiskLegacyBios
- nixos-install-tools.tests.nixos-tests.luksroot
- nixos-install-tools.tests.nixos-tests.luksroot-format1
- nixos-install-tools.tests.nixos-tests.separateBoot
- nixos-install-tools.tests.nixos-tests.lvm
- nixos-install-tools.tests.nixos-tests.luksroot-format2
- nixos-install-tools.tests.nixos-tests.separateBootZfs
- nixos-install-tools.tests.nixos-tests.simpleLabels
- nixos-install-tools.tests.nixos-tests.simpleSpecialised
- nixos-install-tools.tests.nixos-tests.separateBootFat
- nixos-install-tools.tests.nixos-tests.simple
- nixos-install-tools.tests.nixos-tests.simpleProvided
- nixos-install-tools.tests.nixos-tests.simpleUefiGrub
- tests.nixos-functions.nixos-test
- nixos-install-tools.tests.nixos-tests.simpleUefiGrubSpecialisation
- nixos-install-tools.tests.nixos-tests.switchToFlake
- nixos-install-tools.tests.nixos-tests.zfsroot
- nixos-install-tools.tests.nixos-tests.swraid
- nixos-install-tools.tests.nixos-tests.simpleUefiSystemdBoot
- nixos-install-tools.tests.nixos-tests.stratisRoot

  ✅ 1 test built:

- netdata.tests.netdata (netdataCloud.tests.netdata)

  ✅ 2 packages built:

- netdata
- netdataCloud

---
### `aarch64-linux`

  ⏩ 1 package marked as broken and skipped:

- nixos-install-tools.tests.nixos-tests.stratisRoot

  ⏩ 8 packages blacklisted:

- nixos-install-tools.tests.nixos-install-help
- nixos-install-tools
- tests.nixos-functions.nixos-test
- nixos-install-tools.tests.nixos-tests.simpleUefiGrubSpecialisation
- nixos-install-tools.tests.nixos-tests.simpleUefiSystemdBoot
- nixos-install-tools.tests.nixos-tests.simpleUefiGrub
- nixos-install-tools.tests.nixos-tests.gptAutoRoot
- nixos-install-tools.tests.nixos-tests.fullDiskEncryption

  ❌ 1 package failed to build: (ignore, ran on wrong machine, rerun confirmed OK)

- netdata.tests.netdata (netdataCloud.tests.netdata)

  ✅ 2 packages built:

- netdata
- netdataCloud

---

netdata.tests.netdata (QEMU TCG mode on wrong machine is slooooow)
<pre>    ^
  File &quot;/nix/store/r903a0w523yq6sxlwynl0k2dzc6fa44q-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 495, in systemctl
    return self.execute(self._systemctl_command(q, user))
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/r903a0w523yq6sxlwynl0k2dzc6fa44q-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 994, in execute
    return self._execute(
           ~~~~~~~~~~~~~^
        command=command,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        timeout=as_timedelta(timeout) if timeout is not None else None,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/r903a0w523yq6sxlwynl0k2dzc6fa44q-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 1283, in _execute
    self.connect()
    ~~~~~~~~~~~~^^
  File &quot;/nix/store/r903a0w523yq6sxlwynl0k2dzc6fa44q-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 1444, in connect
    raise RuntimeError(&quot;Shell did not start in time&quot;)
RuntimeError: Shell did not start in time</pre>
