From: "twassman" <twassman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fractal: exiting full-window video player results in hang
Date: Fri, 18 Dec 2026 09:36:22 +0000
Message-ID: <604126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/604126
X-GitHub-Login: twassman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218093622.wx1QzChGMJQ8Z5_JZolqT5Scs6tVROeffESiH5aIUhc@z>

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

Exiting the full-window video player (obtained from clicking a video in the timeline) results in the app hanging and becoming unresponsive.

### Steps to reproduce

1. Open a room with a video
2. Open the video in the full-window viewer by clicking on it
3. Exit out of the full-window viewer
4. Observe the app freezing and becoming unresponsive

### Expected behaviour

The app should not hang when exiting from the full-window video player.

### Screenshots

_No response_

### Relevant log output

After opening full-window viewer, many instances of:

```console
(fractal:157614): Gtk-WARNING **: 09:17:37.330: Allocating size to AdwToolbarView 0x60145c0aa4c0 without calling gtk_widget_measure(). How does the code know the size to allocate?
```

After attempting to close full-window viewer, a few instances of:

```console
(fractal:157614): Gdk-WARNING **: 09:17:45.361: gdk_gl_context_make_current() failed
```

### Additional context

This bug occurs when installed from Nixpkgs but not when running in Flatpak 1.18.6.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.68, NixOS, 27.05 (Axolotl), 27.05pre1143916.23bf3288d87f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/cp4yn1ziybbybmnffsvpfb92pg9d7abj-nixos/nixos`

### Notify maintainers

@bobby285271 @jtojnar @nekowinston @theCapypara @thunze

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
GitHub: https://github.com/NixOS/nixpkgs/issues/604126
