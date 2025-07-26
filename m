From: "cornservant" <cornservant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services/system/dbus: switching the implementation from "broker" to "dbus" causes `nixos-rebuild switch` to stall
Date: Sat, 26 Jul 2025 11:42:45 +0000
Message-ID: <428577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428577
X-GitHub-Login: cornservant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

The configuration option `services.dbus.implementation` can take two values "dbus" (which is the default) or "broker". Changing its value from "dbus" to "broker" causes no issues. However, when "broker" is already in use, changing it the option back to "dbus" and rebuilding the system can cause the `nixos-rebuild switch` command to stall at the phase where systemd units are being restarted.


### Steps to reproduce

To reproduce I ran the following in a VM.

NOTE: Doing this on my actual host system bricks the `systemctl` command.
 
1. set `system.dbus.implementation = "broker"`
2. run `sudo nixos-rebuild switch`
3. set `system.dbus.implementation = "dbus"`
4. run `sudo nixos-rebuild switch`
5. Observe that
    a. the switch-to-conf process still runs at 100% CPU usage
    b. `systemctl status dbus` still refers to `dbus-broker`

https://github.com/user-attachments/assets/8de265d9-8ccc-45dd-b002-ed45fe8d0a52

### Expected behaviour

`nixos-rebuild switch` should not stall and the default dbus service should run

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
OS: NixOS 25.05 (Warbler) x86_64
Kernel: 6.15.6
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/428577
