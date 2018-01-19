From: "erosennin" <erosennin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libvirt: add qemu to PATH for libvirtd
Date: Fri, 19 Jan 2018 15:10:34 +0000
Message-ID: <34048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34048
X-GitHub-Login: erosennin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`libvirtd` requires `qemu-img` to manage disk images.

If `qemu-img` is not found by `libvirtd`, attempting to create a `qcow2` image fails with this error:
```
$ cat >/tmp/vol.xml <<EOF
<volume>
  <name>test</name>
  <capacity>1000</capacity>
  <target>
    <format type="qcow2"/>
  </target>
</volume>
EOF
$ virsh -c qemu:///system vol-create --pool default --file /tmp/vol.xml
error: Failed to create vol from /tmp/vol.xml
error: internal error: creation of non-raw file images is not supported without qemu-img.
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34048
base-commit: 1fbf696965ffea797285be3f737c1eb2cb219c08
