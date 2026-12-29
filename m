From: "d-brasher" <d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nix-daemon: tmpfiles rule for unprivileged daemon changes daemon socket permissions
Date: Tue, 29 Dec 2026 16:12:52 +0000
Message-ID: <608989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608989
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229161252.PIdE7n67jS0q7Ix3_B6I1egsY4ICTa2fkCiHU7kk5ZQ@z>

### Nixpkgs version

- Stable (26.11)

### Describe the bug

When running the Nix daemon in unprivileged mode, the following systemd-tmpfiles rule is configured:
nix

`Z /nix/var 0755 ${config.nix.daemonUser} ${config.nix.daemonGroup} - -`

The `Z` directive recursively applies the specified permissions and ownership to `/nix/var` and its contents.

As a result, it changes the permissions of the Nix daemon socket `/nix/var/nix/daemon-socket/socket` from 0666 to 0755.

This prevents regular users from connecting to the daemon and results in:
`error: cannot connect to socket at '/nix/var/nix/daemon-socket/socket': Permission denied`

This issue is also mentioned in the following discussion:
https://discourse.nixos.org/t/rootless-nix-daemon/79266/8

### Steps to reproduce

1. Enable the unprivileged Nix daemon. (set `nix.daemonUser` and other required settings)
2. Attempt to connect to the daemon as a regular user.

### Expected behaviour

The daemon socket should retain its intended permissions (0666), allowing regular users to connect.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Possible fix:

Remove the explicit mode from the tmpfiles rule:

`Z /nix/var - ${config.nix.daemonUser} ${config.nix.daemonGroup} - -`

This preserves existing permissions while still recursively applying the intended ownership.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.70, NixOS, 26.11 (Zokor), 26.11.20261223.a70507a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/6v4r224yjczqbklqvimrdxasdyal5y56-source`

### Notify maintainers

@artemist 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/608989
