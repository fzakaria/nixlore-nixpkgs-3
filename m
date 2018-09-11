From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd: Add thin-provisioning-tools binaries
Date: Tue, 11 Sep 2018 21:33:18 +0000
Message-ID: <46541.c420433116@nixpkgs.nixlore.dev>
In-Reply-To: <46541@nixpkgs.nixlore.dev>
References: <46541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46541#issuecomment-420433116
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji I just managed to bring my system back up after migration to thin volumes using this hack:
```
  boot.initrd.extraUtilsCommands = ''
    copy_bin_and_libs ${pkgs.thin-provisioning-tools}/bin/pdata_tools
    copy_bin_and_libs ${pkgs.thin-provisioning-tools}/bin/thin_check
  '';
  boot.initrd.preLVMCommands = ''
    mkdir -p /etc/lvm
    echo "global/thin_check_executable = \"$(which thin_check)\"" >> /etc/lvm/lvm.conf
  '';
```
just adding `thin_check` symlink and `pdata_tools` binary doesn't cut it.

All other binaries are just symlinks to `pdata_tools` like `thin_check` is, so they add nothing to the size of initrd, but allow to support cached volumes as well as repairing all of them, so I think we should keep them around.

As for adding another option, I though about that, but after I found out that size of initrd doesn't change much, decided to push it without option first. I guess I'll add smth like `enableLVMThinCache`, to highlight support for both cache and thin volumes. Another option would be to add a list of features like `boot.initrd.enableLVMFeatures = [ "thin" "cache" ]` that would also add appropriate kernel modules to initrd as well. In that case we could default  it to smth like `[ "basic" ]` and allow user to specify empty list  to avoid adding LVM stuff altogether if it's not needed.

What do you think?
