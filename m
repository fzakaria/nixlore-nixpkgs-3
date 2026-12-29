From: "d-brasher" <d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nix-daemon: `nix.settings.allowed_users` doesn't work with unprivileged Nix daemon
Date: Tue, 29 Dec 2026 16:05:32 +0000
Message-ID: <608986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608986
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

When running the Nix daemon in unprivileged mode, the daemon is started by the service using:
bash

```bash
${nixPackage}/libexec/nix-nswrapper ${toString cfg.settings.start-id} ${toString cfg.settings.id-count} ${nixPackage}/bin/nix-daemon --daemon
```

With the default configuration:
- start-id = 872415232
- id-count = 8388608

This results in the following UID/GID mapping for the daemon's namespace:

Namespace ID | Host ID | Length
---|---|---
0 | [ nix.daemonUser uid ] | 1
872415232 | 872415232 | 8388608

However, when a normal host user (for example, UID 1000) connects to the daemon, their UID/GID is not covered by this mapping.

As a result, the user is mapped to UID/GID 65534 (nobody) inside the namespace.

If `nix.settings.allowed-users` is not set or it is explicitly set without containing "*", the daemon rejects the connection with:

`error: while processing connection: user 'nobody' is not allowed to connect to the Nix daemon`

No regular user can connect to the unprivileged Nix daemon unless `allowed-users` is configured to allow everyone.

### Steps to reproduce

1. Enable the unprivileged Nix daemon. (set `nix.daemonUser` and other required settings)
2. Leave `nix.settings.allowed-users` unset (or configure it with specific users rather than "*").
3. Attempt to connect to the daemon as a regular user.

### Expected behaviour

The daemon should correctly identify connecting host users inside its user namespace, allowing `allowed-users` to work as intended.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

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
GitHub: https://github.com/NixOS/nixpkgs/issues/608986
