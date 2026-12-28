From: "work-jdannenberg" <work-jdannenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux-firmware: ath11k wifi broken (affecting a lot of AMD Thinkpads)
Date: Mon, 28 Dec 2026 10:44:43 +0000
Message-ID: <608412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608412
X-GitHub-Login: work-jdannenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228104443.jT2gK1LEh5g6l0bg7SZVqW_TYYbmdovKs50B8JNHeQE@z>

### Nixpkgs version

- Stable (26.11)
- Unstable is probably also affected; it has at least the same linux-firmware version, I don't think kernel version is relevant here (not sure though)

### Describe the bug

Upstream bug report: https://bugzilla.kernel.org/show_bug.cgi?id=222492

> journalctl
> 
> Dec 26 18:29:19 flappy kernel: ath11k_pci 0000:01:00.0: failed to power up mhi: -110
> Dec 26 18:29:19 flappy kernel: ath11k_pci 0000:01:00.0: failed to start mhi: -110
> Dec 26 18:29:19 flappy kernel: ath11k_pci 0000:01:00.0: failed to power up :-110
> Dec 26 18:29:19 flappy kernel: ath11k_pci 0000:01:00.0: failed to create soc core: -110
> Dec 26 18:29:19 flappy kernel: ath11k_pci 0000:01:00.0: failed to init core: -110
> Dec 26 18:29:19 flappy kernel: ath11k_pci 0000:01:00.0: probe with driver ath11k_pci failed with error -110
> 
> Mostly users with AMD-based ThinkPads are affected

also:

- https://lore.kernel.org/linux-firmware/CA+i8gKJph_awDP=ezbRTzAa2hzpb6nQQ-4EQB_e-n5NGAcVqFw@mail.gmail.com/
- https://lore.kernel.org/ath11k/my4n94fg.4a2d8c5e-9d2c-4544-ab3b-13b317964966@seagle.sh/
- https://gitlab.com/kernel-firmware/linux-firmware/-/commit/d2f64dafe28f275d763e086463968ca9ee4b05c7

### Steps to reproduce

Update to https://github.com/NixOS/nixpkgs/commit/4689f9c4bd6b00b086f27b90c6d172dc90b54d86 / having linux-firmware at 20261224

### Minimal reproducer

```nix

```

### Expected behaviour

Wifi works

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.71, NixOS, 26.11 (Zokor), 26.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `""`
 - nixpkgs: `/nix/store/d9xxgc30hb7l412vxr08dz48zjwcyx55-source`
```


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/608412
