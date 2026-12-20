From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/cfssl: `ca` option has `defaultText` but no `default`
Date: Sun, 20 Dec 2026 20:59:10 +0000
Message-ID: <605208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/605208
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

See [code](https://github.com/NixOS/nixpkgs/blob/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6/nixos/modules/services/security/cfssl.nix#L42-L46)

Trying to access the value results in an error:

```console
nix-repl> config.services.cfssl.ca
error:
       … while evaluating the attribute 'services.cfssl.ca'
         at «string»:1:1:
            1| config.services.cfssl.ca
             | ^

       … while evaluating the attribute 'value'
         at /nix/store/7h7rlkx7mp8w7v5ga1vpzizh8knmrxkp-source/lib/modules.nix:287:77:
          286|             let
          287|               recurse = mapAttrs (n: v: if v._type or null == "option" then v.value else recurse v);
             |                                                                             ^
          288|             in

       … while evaluating the option `services.cfssl.ca':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: The option `services.cfssl.ca' was accessed but has no value defined. Try setting the option.
```

### Steps to reproduce

N/A

### Expected behaviour

N/A

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

N/A

### Notify maintainers

Maintainerless.

@liberodark & @h7x4, as the most recent committers, can this module be marked for removal?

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
GitHub: https://github.com/NixOS/nixpkgs/issues/605208
