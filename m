From: "Syndamia" <Syndamia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: Can't migrate a VM to NixOS
Date: Wed, 13 Mar 2024 07:14:57 +0000
Message-ID: <32086.c1993708194@nixpkgs.nixlore.dev>
In-Reply-To: <32086@nixpkgs.nixlore.dev>
References: <32086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32086#issuecomment-1993708194
X-GitHub-Login: Syndamia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS the *best* path to the binary is `/run/current-system/sw/bin/qemu-system-x86_64`. Since every package is stored in `/nix/store/hash-packagename-version`, and the hash can change with package versions or with different compile-time settings, `/run/current-system/sw` provides a "generic" path to all binaries.

Just modify the config file with `virsh edit MSEdge` (you can list the names of your virtual machines with `virsh list --all`) and update
```xml
<emulator>/usr/bin/kvm-spice</emulator>
```
to
```xml
<emulator>/run/current-system/sw/bin/qemu-system-x86_64</emulator>
```
If you are using the virtual machine on more than one OS, and you need that line to stay the same, then it may be worth creating an identical config, with the difference being that `emulator` line (you may need to run these commands with `sudo`):
```bash
virsh dumpxml MSEdge > newvm.xml  # Copy MSEdge config to newvm.xml
$EDITOR newvm.xml                 # Edit newvm.xml (change the emulator line; feel free to use your text editor of choice, instead of $EDITOR)
virsh create newvm.xml            # Add the new virtual machine
```
Finally, there is the possibility of updating the `/usr/bin/kvm-spice` symlink, so it points to the aforementioned path, but I would vote against it.

In any case, this is more of a personal configuration issue than a NixOS issue, so I would say this can be marked as resolved.
