From: "maartensson" <maartensson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/haproxy: systemd service does not reload on config updates
Date: Wed, 16 Dec 2026 19:16:40 +0000
Message-ID: <603365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603365
X-GitHub-Login: maartensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

HAproxy service does not reload after applying config changes in the nixos configuration and  running nixos-rebuild switch. 

This behavior creates some confusion. 

I'm currently patching it locally with this override: 

```nix
  systemd.services.haproxy.reloadTriggers = lib.mkForce [
    config.environment.etc."haproxy.cfg".source
  ];
``` 

### Steps to reproduce

use services.haproxy with one configuration, and change the configuration run nixos-rebuild switch and watch the change is not applied until you run systemctl reload haproxy

### Expected behaviour

to get automatic reloaded the service when applying changes in nix configuration and running nixos-rebuild switch

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.67, NixOS, 26.11 (Zokor), 26.11.20261215.1a16474`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/qibg7f1b28b08bib795qxwqvqfbjg50a-source`

### Notify maintainers

@vifino 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/603365
