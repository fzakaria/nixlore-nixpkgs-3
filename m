From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/cgit: nginx configuration error via gixy for unanchored_regex
Date: Sun, 27 Dec 2026 21:22:15 +0000
Message-ID: <608226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608226
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

I've just started getting this error during rebuild related to gixy complaining about an unanchored_regex due to code this module is generating.

### Steps to reproduce

Create a new cgit service via ```services.cgit."arrakis.bitgnome.net".nginx.location = "/nipsy/git/";```.

### Expected behaviour

We shouldn't be tripping up gixy with generated configuration syntax.

### Screenshots

_No response_

### Relevant log output

```console
>> Problem: [unanchored_regex] Regular expression without anchors matches anywhere in the input.
Description: A regular expression without anchors matches its pattern anywhere in the request URI or host name, so it also applies to requests it was not written for.
Additional info: https://gixy.io/plugins/unanchored_regex/
Reason: This regular expression, or one of its alternatives, is not anchored with `^` or `$`, so it can match anywhere in the input.
Pseudo config:

server {
        server_name arrakis.bitgnome.net;

        location ~ /nipsy/git/.+/(info/refs|git-upload-pack) {
        }
}
```

### Additional context

Specifying ```services.nginx.checkConfig.skips = [ "unanchored_regex"];``` will presumably workaround the issue for now, albeit disabling this check globally which isn't ideal.

### System metadata

```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.11, NixOS, 27.05 (Axolotl), 27.05.20261216.23bf328`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/5q9z4gxizaxcifgzyvg7nzccqi2chxm5-source`
```

### Notify maintainers

@bjornfor @alyssais @sternenseemann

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
GitHub: https://github.com/NixOS/nixpkgs/issues/608226
