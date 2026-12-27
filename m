From: "johkneisl" <johkneisl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/navidrome: presumed transposition error
Date: Sun, 27 Dec 2026 02:04:47 +0000
Message-ID: <607854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607854
X-GitHub-Login: johkneisl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

If you look at this line in the navidrome module 
https://github.com/NixOS/nixpkgs/blob/901c54c08bdc20e00c2b3c73716b97497b1b3c74/nixos/modules/services/audio/navidrome.nix#L188

There seems to be transposition error.

```
-p Group=${cfg.user} \
-p User=${cfg.group} \
```
I would assume, it ought to be the other way around. 
I don't know much about navidrome and nix or github though,
and won't touch it myself.


### Steps to reproduce

There's nothing to reproduce here, as it compiles fine. 
However it may lead to unexpected behavior. 
One might test it by assigning different names to user and group, 
and observing the behavior.

### Expected behaviour

The assignment should be correct.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

-  system: `"x86_64-linux"`
 - host os: `Linux 6.18.70, NixOS, 26.11 (Zokor), 26.11.3221.1fbe61b5b277`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/1bgh472iwb77gx7aq16ndd9sn11cqfa8-nixos-26.11.3221.1fbe61b5b277/nixos`

### Notify maintainers


@fsnkty 
@tebriel 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/607854
