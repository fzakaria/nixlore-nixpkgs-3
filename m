From: "nikp123" <nikp123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/udisks2: mountOnMedia is a data nuking hazard
Date: Wed, 23 Dec 2026 03:15:03 +0000
Message-ID: <606253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606253
X-GitHub-Login: nikp123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223031503.CsffvYyblqg7nct3S__uV53oJoZm00OlDTntmWKUu-s@z>

### Nixpkgs version

- Stable (26.11)

### Describe the bug

Hi, I have ran into something I'd consider an UX hazard.

Background:
- Long ago, while I was first setting up my first NixOS machine I have set up ``services.udisks2.mountOnMedia`` as it's the layout I generally prefer. I find the user-specific paths to be both ugly and confusing when trying to navigate and my computers are single-user-at-a-time anyway. I probably read that warning about ``/media`` being wiped but since my filesystems/subvolumes were only going to get mounted there I didn't have any worries about it.

- Fast forward a few years and I'm trying out bcachefs by migrating away from my existing BTRFS setup and it specifically states that it does not support mounting the same filesystem multiple times nor is the subvolume mounting ability merged as of now (23/12/2026). My existing setup had something like a ``DATA`` volume that's not necessarily user-data, but miscellaneous stuff like programs and video games that might be used by other users, think of it as shared data volume between accounts. Since I did not want to break every single path in this migration, I've decided to keep the same layout in spite of me not being able to mount a subvolume there anymore.

The disaster:
- Alas, I *move* the data to that directory as if to emulate my old subvolume layout but its all on the same root filesystem.
- I do a ``nixos-rebuild`` to consolidate the new layout and reboot.
- Firstly, my OS broke, but that was due to dependencies. And in my investigation I find out that udisks2 is wiping ``/media`` on boot.

Thankfully as I've said its literally just program data and video game files, nothing of true value has been lost (I think 😅 ).

Anyway I completely understand the reasoning behind this mechanism and I personally should've been more careful about something like this, but something about having a NixOS option not named "delete data" literally wipe a directory on boot didn't sit right with me. It's true behaviour is masked until you decide to check the option on ``search.nixos.org`` or MyNixOS.

Suggested fix:
My suggestion, in order to prevent this from happening to anybody else would be to mount a tmpfs on /media instead. That way if a bad program leaves junk files in /media, they'd get lost on reboot as well as they're wiped from RAM. BUT, it prevents disaster in scenarios like this because it won't delete existing data that has been placed there by accident (because I forgot about this mechanism of the /media folder).

Anyway, I hope some of y'all had a laugh over this because of the obvious silliness. But in general, I'd prefer to not have this happen to someone else if it can be helped. Cheers.

Responsible code:
https://github.com/NixOS/nixpkgs/blob/1fbe61b5b2777efca71359c92e61e1a638760997/nixos/modules/services/hardware/udisks2.nix#L102

### Steps to reproduce

1. Build system with ``services.udisks2.mountOnMedia`` set to ``true``.
2. Copy data offline to ``/media/${whatever}``.
3. Boot into system.
4. Data permanently wiped.

### Expected behaviour

Kind of the same but hopefully without data loss in offline data being moved there scenarios

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.6-zen1, NixOS, 26.11 (Zokor), 26.11.20261130.8ffbc60`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.24.3) 2.35.6`
 - nixpkgs: `/nix/store/460wz94qcqn38ba14jmkvsfc88lzg49v-source`

### Notify maintainers

@JohnAZoidberg 
@jtojnar 
@Hythera 
@hesiod 

Sorry if any of you don't maintain the "udisks2" module, I just had to work off of ``nix eval nixpkgs#udisks2.meta.maintainers`` since there was no maintainers in the module itself.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606253
