From: "lopiuh" <lopiuh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/zfs: pool import in systemd stage 1 is not ordered after hibernate resume (data loss)
Date: Thu, 24 Dec 2026 13:13:19 +0000
Message-ID: <606911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606911
X-GitHub-Login: lopiuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

I had issues with zfs, hibernate and zfs pool corruption under debian. At the moment I try to find my way to nixos and dig a little bit deaper.

I know that NixOS recommends not using hibernation with ZFS, but in reality people (me) do it anyway, so in these cases the best thing could be to contribute as much as possible to preventing the error.

As far as I understand the problem, at boot, two things start at the same time: the writable import of the pool and the reloading of the old memory. A newer state is already on the disk and an old one is fetched into RAM from hibernation file. This leads to an attempt to write an old state over a newer one, and to data corruption.

Please be a little patient with me, I'm still a noob.

 The tests, the analysis, the title and the notes below were done by an AI (Claude), I did not do these on my own, just spent the hardware ;-). My sentences are partly machine-translated.

German original
Beim Hochfahren starten zwei Dinge gleichzeitig: das schreibende Einbinden des Pools und das Nachladen des alten Speichers. Ein neuerer Stand befindet sich bereits auf der Platte und ein alter im RAM. Das führt dazu, dass versucht wird, einen alten Stand auf einen neueren Stand zu schreiben, und führt zu Datenkorruption.

Ich weiß, dass NixOS empfiehlt, Hibernation unter ZFS nicht zu nutzen, aber in Wirklichkeit wird es doch getan, also könnte in diesen Fällen das Beste sein, so viel wie möglich zum Verhindern des Fehlers beizutragen.

Lösung: serialisieren, erst den Speicher nachladen, dann den Pool einbinden.

Das Ganze hat nur eine KI (Claude) durchgeführt, ich habe nichts selbst gemacht. Meine Sätze sind maschinell übersetzt.

- Units: `zfs-import-<pool>.service`, `systemd-hibernate-resume.service`
- Option: `boot.zfs.unsafeAllowHibernation = true`
- `master`: no ordering (2026-12-24)
- Related: #106093 (closed), #208037 (scripted stage 1 only), openzfs/zfs#17701 (separate bug)

### Steps to reproduce

1. ZFS pool imported in the systemd initrd, swap on a separate LV
2. Oneshot with `sleep 4`, ordered before `systemd-hibernate-resume.service`
3. Hibernate, resume, repeat, reboot

| Test | Import before resume |
|---|---|
| no delay | 0 of 30 cycles |
| 4 s delay | 8 of 8 cycles |
| 4 s delay, with ordering | 0 of 6 cycles |

- After the 8 cycles: about 11 minutes of changes gone, no error from `zpool status` or scrub (`zfs_txg_timeout` was raised)
- Second run, default timeout, 9 cycles, forced reset: pool no longer importable normally (openzfs/zfs#17701 may have contributed)

### Expected behaviour

Serialize it: first reload the memory, then import the pool.

Used in 34 cycles, all fine:
```nix
boot.initrd.systemd.services."zfs-import-${pool}".after = [
  "systemd-hibernate-resume.service"
  "local-fs-pre.target"
];
```
### Screenshots

_No response_

### Relevant log output
```console
# Normal boot, no delay
[1.600] Starting Import ZFS pool "<pool>"...
[3.482] Finished Cryptography Setup for crypt.
[3.536] systemd-hibernate-resume: Unable to resume from device ... continuing boot process.
[3.774] Successfully imported <pool>
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.70, NixOS, 26.11 (Zokor), 26.11.3221.1fbe61b5b277`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/1bgh472iwb77gx7aq16ndd9sn11cqfa8-nixos-26.11.3221.1fbe61b5b277/nixos`

ZFS 2.4.5, systemd 262.2

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/606911
