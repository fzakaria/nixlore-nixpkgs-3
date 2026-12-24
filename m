From: "NikoPit" <NikoPit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: obs-studio: macOS TCC permissions (screen capture, audio, etc.) silently denied without prompt
Date: Thu, 24 Dec 2026 08:23:12 +0000
Message-ID: <606815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606815
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

When i start `obs-studio`, there is no permission popups that asks me for permissions for screen recording and stuff, they just got silently denied, which basically makes the thing unusable due to not having screen recording permissions.

### Steps to reproduce

1. Install obs-studio on darwin
2. Open it
3. The screen recording stuff are all unavalible, screen is black, no audio
4. Theres no popup asking you for permission

### Minimal reproducer

```nix

```

### Expected behaviour

It should show a popup that asks me for the permission

### Screenshots

_No response_

### Relevant log output

```console
16:00:59.174: [macOS] Permission for audio device access denied.
16:00:59.175: [macOS] Permission for video device access denied.
16:00:59.175: [macOS] Permission for input monitoring denied.
16:00:59.176: [macOS] Permission for screen capture denied.
16:00:59.176: [hotkeys-cocoa]: No event permissions, could not add global hotkeys.
16:00:59.796: [ mac-screencapture ]: Unable to get list of available applications or windows. Please check if OBS has necessary screen capture permissions.
16:00:59.796: [ mac-screencapture ]: init_screen_stream: Invalid target display ID:  0
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.95.4`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/5q9z4gxizaxcifgzyvg7nzccqi2chxm5-source`

### Notify maintainers

@jb55 
@materusPL 
@fpletz 
@moeleak 
@Mistyttm 
@iedame 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/606815
