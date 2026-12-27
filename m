From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2: enable structuredAttrs
Date: Sun, 27 Dec 2026 22:07:08 +0000
Message-ID: <607798.c8131641242@nixpkgs.nixlore.dev>
In-Reply-To: <607798@nixpkgs.nixlore.dev>
References: <607798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607798#issuecomment-8131641242
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227220708.fhqXVKKQUCiEljaBRbHZavmGkCBqanoVECRPrcp9kCM@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607798`
Commit: `d9659051ab48edbf8c4daa50d64dc784010db985`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- OVMFFull
- quickemu
- quickgui

  ✅ 42 packages built:

- OVMF-cloud-hypervisor
- OVMF
- OVMF-inteltdx
- OVMF-xen
- edk2
- edk2-uefi-shell
- OVMF-amdsev
- goldboot
- collectd
- appvm
- kraft
- libvirt
- librenms
- libvirt-glib
- libvmi
- mgmt
- minikube
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- field-monitor
- ocamlPackages.oxenstored (ocamlPackages_latest.oxenstored)
- perlPackages.SysVirt (perl5Packages.SysVirt)
- gnome-boxes
- libvirt-dbus
- python314Packages.libvirt-python
- xen (python314Packages.xen)
- podman-bootc
- python315Packages.guestfs
- python315Packages.xen
- qemu_xen
- python315Packages.libvirt-python
- libguestfs (python314Packages.guestfs)
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- rubyPackages_4_0.ruby-libvirt
- prometheus-libvirt-exporter
- virt-top
- virt-manager
- virt-viewer
- xen-guest-agent
- vagrant
- virtnbdbackup
- diffoscope
- virt-v2v

---

OVMFFull
<pre>        args.enrolldefaultkeys,
        ^^^^^^^^^^^^^^^^^^^^^^^
        args.enrolldefaultkeys.split(os.path.sep)[-1]
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/build/debian/python/UEFI/Filesystems.py&quot;, line 53, in insert_file
    subprocess.check_call(
    ~~~~~~~~~~~~~~~~~~~~~^
        [
        ^
            &#x27;mcopy&#x27;, &#x27;-i&#x27;, self.path, src, &#x27;::%s&#x27; % (dest)
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        ]
        ^
    )
    ^
  File &quot;/nix/store/5bzfxnxs1kgnvl1rs81br8wfr668khb0-python3-3.14.11-env/lib/python3.14/subprocess.py&quot;, line 420, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;mcopy&#x27;, &#x27;-i&#x27;, &#x27;/build/tmpkihwpjp3&#x27;, &#x27;X64/EnrollDefaultKeys.efi&#x27;, &#x27;::EnrollDefaultKeys.efi&#x27;]&#x27; returned non-zero exit status 1.</pre>

Not quite sure yet what is going on here...
