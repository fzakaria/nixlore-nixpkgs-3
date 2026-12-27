From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: epiphany: YouTube video playback is unreliable
Date: Sun, 27 Dec 2026 03:48:27 +0000
Message-ID: <607884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607884
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

Some videos play, others show a green frame or blurry visuals and only play audio.

### Steps to reproduce

non working video (audio still playing):
https://www.youtube.com/watch?v=3w2UoMHRWjI (codec: av01)
https://www.youtube.com/watch?v=eXPNkiM76hI (avc1)

works when reloading or restarting the browser. check which codec you got wth right click and statistics

working video:
https://www.youtube.com/watch?v=l72tdDtv3Xg (codec: vp09)

issue might be the codec

don't open when logged in or the algorithm will make you a gay furry lol

### Minimal reproducer
```nix
Install GNOME
```
### Expected behaviour

A browser shipped by default should work with popular websites like youtube.

### Screenshots

https://github.com/user-attachments/assets/e374718c-abc8-452f-a005-c55e5172aaac

### Relevant log output
```console

```
### Additional context

Maybe related to missing codecs on GNOME i reported in 2019: https://github.com/NixOS/nixpkgs/issues/53631

Similar issue: https://github.com/NixOS/nixpkgs/issues/221102

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.70, NixOS, 26.11 (Zokor), 26.11.3221.1fbe61b5b277`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"agenix, home-manager-26.11.tar.gz, nixos-26.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/store/hb5z3q8kr5yz1j4vjyc6y4w04c8icq3n-nixos-26.11/nixos`

### Notify maintainers

@jtojnar also affects @NixOS/pantheon because they ship it by default, which i think always was a bad choice, because it does not work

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
GitHub: https://github.com/NixOS/nixpkgs/issues/607884
