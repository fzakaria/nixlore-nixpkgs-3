From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-generate-config interacts badly with swapDevices.*.randomEncryption.enable=true
Date: Wed, 29 Apr 2020 20:35:34 +0000
Message-ID: <86353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86353
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
My swap devices are encrypted with random keys, using `swapDevices.*.randomEncryption.enable = true`.

When I run `nixos-generate-config`, I get something like this in `hardware-configuration.nix`:

    swapDevices =
      [ { device = "/dev/disk/by-uuid/8c28d4f9-6ad2-4295-a43c-344533ef56d5"; }
        { device = "/dev/disk/by-uuid/2eccea7d-d7ed-426e-8ef1-bc96246e9256"; }
      ];

The trouble is, those uuids won't exist on the next boot (I think they're different every time), so NixOS hangs for 90 seconds during boot waiting for them to appear.

I know of three workarounds:

* Edit `hardware-configuration.nix` to remove them. But I'm not supposed to edit that file, according to the comment at the top.
* Use `lib.mkForce` in `configuration.nix` to override the `swapDevices` from `hardware-configuration.nix`. But this breaks `zramSwap`: see https://github.com/NixOS/nixpkgs/issues/86061
* I just discovered `nixos-generate-config` has a `--no-filesystems` option. I haven't tried it yet, but I assume it will fix my problem.


**To Reproduce**
1. Enable `randomEncryption`. For example, my `configuration.nix` is posted [here](https://discourse.nixos.org/t/zramswap-enable-true-does-nothing/6734?u=falsifian). To properly reproduce the problem, you should leave out `mkForce` from the `swapDevices` attribute (I put that in as a workaround.)
2. After rebooting (or maybe just switching) with `randomEncryption` enabled, run nixos-generate-config. Observe the `swapDevices` entry in `hardware-configuration.nix` pointing to ephemeral UUIDs.
3. If you run `nixos-rebuild boot` and reboot, and you didn't use the `mkForce` workaround, then you should see the system hang for 90s on boot waiting for those old ephemeral UUIDs to appear.

**Expected behavior**
`nixos-generate-config` should not add the swap devices to `hardware-configuration.nix`.

(Why do filesystems and swap devices go into `hardware-configuration.nix` rather than `configuration.nix`? It seems like it's useful to have those automated the first time I install NixOS, but I can't think of a reason I'd want `nixos-generate-config` to change them on its own later. Having `nixos-generate-config` put them in `configuration.nix` would achieve the behaviour I want, which is to not mess with them after installation.)

**Notify maintainers**
Picking on two people who authered recent-ish commits in `nixos-generate-config.pl`:
@bjornfor
@buckley310

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.33, NixOS, 20.03.1445.95b9c99f6d0 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(james): `""`
 - channels(root): `"nixos-20.03.1445.95b9c99f6d0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86353
