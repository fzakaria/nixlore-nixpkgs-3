From: "Sha1rholder" <Sha1rholder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: brave: frequently dropping crash report but doesn't "actually" crash
Date: Fri, 25 Dec 2026 11:34:13 +0000
Message-ID: <607196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607196
X-GitHub-Login: Sha1rholder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

KDE frequently reports crash of brave, though I can't see if there's anything that "actually" crashed.

https://github.com/user-attachments/assets/eec321ce-dc54-4e87-8252-c1f80826e4ba
```txt
           PID: 333865 (brave)
           TID: 333893 (ServiceWorker t)
           UID: 1001 (sha1r)
           GID: 100 (users)
        Signal: 4 (ILL) si_code: ILL_ILLOPN
     Timestamp: Fri 2026-12-25 19:21:21 CST (9min ago)
  Command Line: $'/nix/store/hwd15wnmvcbka9l726cc4i30pbyalknf-brave-1.101.67/opt/brave.com/brave/brave --type=renderer --crashpad-handler-pid=234126 --enable-crash-reporter=9fa334e1-cc6f-4fe7-ba36-2fa23fe14ea0, --extension-process --enable-distillability-service --origin-trial-public-key=bYUKPJoPnCxeNvu72j4EmPuK7tr1PAC7SHh8ld9Mw3E=,fMS4mpO6buLQ/QMd+zJmxzty/VQ6B1EUZqoCU04zoRU= --change-stack-guard-on-fork=enable --ozone-platform=wayland --lang=en-US --num-raster-threads=4 --enable-main-frame-before-activation --renderer-client-id=439 --launch-time-ticks=97321355730 --shared-files=v8_context_snapshot_data:100 --metrics-shmem-handle=4,i,5711780255302652937,2179363908476506937,1572864 --field-trial-handle=3,i,10396518503046770866,9963130056327839742,262144 --enable-features=AcceleratedVideoDecodeLinuxGL,AcceleratedVideoEncoder --disable-features=OutdatedBuildDetector,UseChromeOSDirectVideoDecoder --variations-seed-version=main@4c1086150a0598314f1267551c1bbc695df71334 --pseudonymization-salt-handle=7,i,8730207447697247894,14382730117742036863,4 --trace-process-track-uuid=3190709397673243205'
    Executable: /nix/store/hwd15wnmvcbka9l726cc4i30pbyalknf-brave-1.101.67/opt/brave.com/brave/brave
 Control Group: /user.slice/user-1001.slice/user@1001.service/app.slice/app-org.chromium.Chromium-234108.scope
          Unit: user@1001.service
     User Unit: app-org.chromium.Chromium-234108.scope
         Slice: user-1001.slice
     Owner UID: 1001 (sha1r)
       Boot ID: a16212d64c7e4094baaf21a0542e567a
    Machine ID: 7015e0574d2f4884a3195e4e612abbdb
      Hostname: BlackNixOS
       Storage: /var/lib/systemd/coredump/core.brave.1001.a16212d64c7e4094baaf21a0542e567a.333865.1798197681000000.zst (present)
  Size on Disk: 1.8M
       Message: Process 333865 (brave) of user 1001 dumped core.
                
                Stack trace of thread 12:
                #0  0x000061a2a748b48d n/a (n/a + 0x0)
                ELF object binary architecture: AMD x86-64
```
### Steps to reproduce

Just run brave browser and wait for a while.

### Minimal reproducer
```nix

```
### Expected behaviour

It doesn't crash

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```console
~> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.10, NixOS, 26.11 (Zokor), 26.11.20261223.a70507a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `""`
 - nixpkgs: `/nix/store/6v4r224yjczqbklqvimrdxasdyal5y56-source`
```
### Notify maintainers

_No response_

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
GitHub: https://github.com/NixOS/nixpkgs/issues/607196
