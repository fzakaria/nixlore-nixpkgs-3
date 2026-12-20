From: "equaeghe" <equaeghe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Backport_to_Stable:_libfprint-2-tod1-broadcom-cv3plus_6.3.299-6?= =?utf-8?q?.3.040.0_=E2=86=92_6.4.372-6.4.062.0?=
Date: Sun, 20 Dec 2026 15:10:47 +0000
Message-ID: <605083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/605083
X-GitHub-Login: equaeghe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Package name

libfprint-2-tod1-broadcom-cv3plus

### Version in unstable

6.4.372-6.4.062.0

### Version in stable

6.3.299-6.3.040.0

### Reasoning for backport

On my Dell Pro 5 14 (P514260) laptop, the version in stable cannot initialize the ControlVault 3 Plus chip, so the machine's built-in smartcard reader and the fingerprint reader are unusable. The version in unstable fixes this, so this request is for a fix that makes hardware work, not a feature update.

**Hardware:**
Broadcom ControlVault 3 Plus (Citadel B0 CID7), shown by `lsusb` as `0a5c:5860 Broadcom Corp. 58200`.

**Behavior with 6.3.299-6.3.040.0 (stable):**
- The chip enumerates as `0a5c:5860` (bootloader mode, no firmware), with a single vendor-specific USB interface and no CCID interface. `pcscd` ignores it and `pcsc_scan` finds no reader.
- fprintd loads the SBI into RAM successfully, but writing it to flash fails every time, also from a clean cold boot:
  ```
  Writing /var/lib/fprint/.broadcomCv3plusFW/bcmsbiCitadelB0_7.otp to flash
  Error: 0xb from cv_flash_update()
  ERROR: Failed to update SBI, status: 0xb
  FwUpgradeError. Check Firmware Files or CID used or Hardware etc. Error: 0x7
  Ignoring device due to initialization error
  ```
  The chip stays at `0a5c:5860`.

**Behaviour with 6.4.372-6.4.062.0 (unstable, used on this machine via `import inputs.nixpkgs-unstable { ... }`):**
- Same hardware, same clean cold boot. The ControlVault firmware update completes (`Control Vault firmware upgrade successful`) and the device re-enumerates as `0a5c:5865`.
- `pcsc_scan` lists `Broadcom Corp 58200 [Contacted SmartCard]` and reads a card; a passkey login with that card works.
- `fprintd-list` shows the fingerprint device, and `fprintd-enroll` runs through its enrollment stages.
- The flash persists across a power cycle. After a cold boot the device is `0a5c:5865` and the reader works without fprintd running.

This laptop originally came with Ubuntu 24.04 LTS. There it worked and showed `0a5c:5865`, so I assumed it would work as well under NixOS, but it didn't and I spent a good amount of time investigating this issue. The current stable driver effectively soft-bricked the hardware.

Also see: https://copr.fedorainfracloud.org/coprs/grahamwhiteuk/libfprint-tod

**AI use disclosure:**
Diagnosed with the help of Claude, which also provided the first draft of this bug report. I rewrote that for brevity and confirm all points described.

### Notify maintainers

@aionescu @pitkling 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this backport does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+in%3Atitle+backport).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+port+to+stable%22+).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/605083
