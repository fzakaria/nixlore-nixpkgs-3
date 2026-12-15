From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode: copilot refuses to run because it cannot find OpenSSL 3
Date: Tue, 15 Dec 2026 16:25:41 +0000
Message-ID: <602843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/602843
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

https://github.com/user-attachments/assets/fbfceadd-c1ab-45d4-b0a5-ab5b75d3568a

### Steps to reproduce

Open code, sign into github, hover in the copilot chat window for a few seconds, the error pops up:

> Models couldn't be loaded
>
> Copilot needs OpenSSL 3 on this Linux machine. Install it, for example with the libssl3t64 or libssl3 package on Debian and Ubuntu, or openssl3-libs on Fedora, then restart the agent host.

### Minimal reproducer
```nix

```
### Expected behaviour

Expectation is that the copilot chat window allows users to chat with the copilot models.

### Screenshots

_No response_

### Relevant log output
```console
$ ldd /nix/store/wxqhvbjwb3wqsmf6m2fawyja90k05fkw-vscode-1.150.0/lib/vscode/code | grep '\(ssl\|tls\)'
	libgnutls.so.30 => /nix/store/irh58j49pi1vwr4971axp6nhm55rg841-gnutls-3.8.14/lib/libgnutls.so.30 (0x000079beda000000)
```
### Additional context

On 93e159b2e, vscode 150.0. Didn't work on 1.149.0 either. Used to work but don't quite recall the version with which it works as it was months ago.

### System metadata
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.66, NixOS, 26.11 (Zokor), 26.11.git.pkgs-57e178677.conf-8c48ceDIR`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `~/src/nix/pkgs`
```
(Relevant nixpkgs commit is 93e159b2e)

### Notify maintainers

@eadwu @bobby285271 @johnrtitor @JeffLabonte @wetrustinprize @oenu @yuannan

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/602843
