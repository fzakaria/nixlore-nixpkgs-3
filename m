From: "FirelightFlagboy" <FirelightFlagboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/shells-environment: cannot overwrite non-directory '/bin' with directory '/.bin.tmp'
Date: Thu, 17 Dec 2026 16:20:10 +0000
Message-ID: <603826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603826
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

I can no longer switch to a new configuration with `nh os switch`, the script `switch-to-configuration` fail with an error

### Steps to reproduce

No special steps to provide as I do not config `environment.binsh` nor `environment.createBinSh`.

I'm using nix at commit: 0e38b80

### Expected behaviour

I expect that the replacement of the old `/bin` with the new to be successfull

### Screenshots

_No response_

### Relevant log output

```console
Starting [systemd-run] /nix/store/hlrhw6jkzz652pxq7vc3ama1pjmdc746-nixos-system-phobos-27.05.20261215.0e38b80/bin/switch-to-configuration test...
Started [systemd-run] /nix/store/hlrhw6jkzz652pxq7vc3ama1pjmdc746-nixos-system-phobos-27.05.20261215.0e38b80/bin/switch-to-configuration test.
Checking switch inhibitors... done
switching to system configuration /nix/store/hlrhw6jkzz652pxq7vc3ama1pjmdc746-nixos-system-phobos-27.05.20261215.0e38b80
activating the configuration...
mv: cannot overwrite non-directory '/bin' with directory '/.bin.tmp'
Activation script snippet 'binsh' failed (1)
setting up /etc...
Failed to run activate script
reloading user units for redacted...
restarting the following user units: nixos-activation.service
restarting sysinit-reactivation.target
switching to system configuration /nix/store/hlrhw6jkzz652pxq7vc3ama1pjmdc746-nixos-system-phobos-27.05.20261215.0e38b80 failed (status 2)
nixos-rebuild-switch-to-configuration.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
nixos-rebuild-switch-to-configuration.service: Failed with result 'exit-code'.
nixos-rebuild-switch-to-configuration.service: Consumed 223ms CPU time over 1.248s wall clock time, 12.6M memory peak, 7M written to disk.
! Activation failed; the new generation will not be added to the bootloader. Pass --continue-on-activation-failure to override. (nh/crates/nh-nixos/src/nixos.rs:337)
```

### Additional context

By reading the error I think the error come from:

https://github.com/NixOS/nixpkgs/blob/a88b3eb04d408e74a6475c451704dcf841a3470d/nixos/modules/config/shells-environment.nix#L296

The reason for me to think that is the [above check](https://github.com/NixOS/nixpkgs/blob/a88b3eb04d408e74a6475c451704dcf841a3470d/nixos/modules/config/shells-environment.nix#L291) is false because `/bin` is a link:

```console
$ ls -ld /bin
lrwxrwxrwx - root 17 Dec 10:36  /bin -> usr/bin
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.9, NixOS, 27.05 (Axolotl), 27.05.20261215.0e38b80`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/7h7rlkx7mp8w7v5ga1vpzizh8knmrxkp-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/603826
