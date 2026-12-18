From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/snapper: misconfigured (outdated?) service dependencies
Date: Fri, 18 Dec 2026 12:50:51 +0000
Message-ID: <604201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/604201
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

I noticed the systemd units created by https://github.com/NixOS/nixpkgs/blob/nixos-26.11/nixos/modules/services/misc/snapper.nix are missing a few dependencies.

For example, `systemctl cat snapper-timeline.service` prints

```ini
# /etc/systemd/system/snapper-timeline.service -> /nix/store/fzvnw73rsmcx3dib9slpjgg499d2gw6v-unit-snapper-timeline.service/snapper-timeline.service
[Unit]
Description=Timeline of Snapper Snapshots
Documentation=man:snapper(8) man:snapper-configs(5)
Requires=local-fs.target

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/vhqlswk5zcr2nx2zj8wa0rq2k7qjm9xm-glibc-locales-2.44-79/lib/locale/locale-archive"
Environment="PATH=/nix/store/dq6g7c4js4914pngiy51mj19jj1fnd27-coreutils-9.12/bin:/nix/store/m1zh4kxi9s7ybkngk8lhxvsvjss4nr9s-findutils-4.11.0/bin:/nix/stor>
Environment="TZDIR=/nix/store/iwd7kh1qhwy4zchb8bgf8kv1jhhgl62c-tzdata-2026f/share/zoneinfo"
ExecStart=/nix/store/2f5lmwk194p134xj68vg1fmj8z1lc23r-snapper-0.13.2/lib/snapper/systemd-helper --timeline
```

in nixos, which is obviously missing a dependency on dbus.

For reference, here's the service definition from an up-to-date opensuse tumbleweed:

```ini
# /usr/lib/systemd/system/snapper-timeline.service
[Unit]
Description=Timeline of Snapper Snapshots
Documentation=man:snapper(8) man:snapper-configs(5)
Requires=dbus.service
After=dbus.service
Requires=nss-user-lookup.target
After=nss-user-lookup.target

[Service]
Type=simple
ExecStart=/usr/lib/snapper/systemd-helper --timeline

CapabilityBoundingSet=CAP_DAC_OVERRIDE CAP_FOWNER CAP_CHOWN CAP_FSETID CAP_SETFCAP CAP_SYS_ADMIN CAP_SYS_MODULE CAP_IPC_LOCK CAP_SYS_NICE
LockPersonality=true
NoNewPrivileges=false
PrivateNetwork=true
ProtectHostname=true
RestrictAddressFamilies=AF_UNIX
RestrictRealtime=true
```




### Steps to reproduce

n/a :)

### Expected behaviour

n/a :)

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

100% irrelevant :)

### Notify maintainers

@Djabx @booxter 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/604201
