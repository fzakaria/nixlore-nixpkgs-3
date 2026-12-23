From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calibre-no-speech: identical to normal calibre package
Date: Wed, 23 Dec 2026 12:42:13 +0000
Message-ID: <606396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606396
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

I tried to cut down on the closure size of my system and realized `calibre` has quite a large footprint because it features TTS dependencies used for audio generation. I then installed `calibre-no-speech` and thought that would get rid of the unused TTS features, but the package is actually identical to the normal calibre.

### Steps to reproduce

After normalizing for self referential hashes, both package closures are bit-to-bit identical:
```bash
rev=23bf3288d87fd6d46b0f2ef6e7050b770839f5d6
for p in $(nix build --no-link --print-out-paths github:NixOS/nixpkgs/$rev#{calibre,calibre-no-speech}); do
  hash=$(basename "$p" | cut -c1-32)
  nix-store --dump "$p" | LC_ALL=C sed "s/$hash/HASH/g" | sha256sum
done
```

### Minimal reproducer

```nix

```

### Expected behaviour

`calibre-no-speech` should be significantly smaller than `calibre` and drop all/most of the TTS deps.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

The biggest offender seems to be `mbrola-voices` weighing in at about 645MiB.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.68, NixOS, 27.05 (Axolotl), 27.05.20261216.23bf328`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/5q9z4gxizaxcifgzyvg7nzccqi2chxm5-source`

### Notify maintainers

@pSub @sempiternal-aurora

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
GitHub: https://github.com/NixOS/nixpkgs/issues/606396
