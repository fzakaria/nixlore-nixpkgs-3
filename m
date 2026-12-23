From: "jy549883" <jy549883@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GitComet: kernel panic
Date: Wed, 23 Dec 2026 14:45:35 +0000
Message-ID: <606467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606467
X-GitHub-Login: jy549883
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

See GitComet  [issues #1024](https://github.com/Auto-Explore/GitComet/issues/1024).

App crashes on opening with a kernel panic due to not being able to access the OpenGL drivers.

# Fix
I have installed this in my Nix Profile on my openSUSE Slowroll system. I was able to run it properly by running it with the following command:
/nix/var/nix/profiles/shared/bin/nixGLIntel gitcomet

The package needs to have a prerequisite of an OpenGL driver installed and the launcher needs to be modified to launch this app using the pre-installed OpenGL driver.

A better fix would be to have the gitcomet command to actually be a script that runs the command via an OpenGL command instead of being ran directly.

This may be an artifact of Nix Profile installation only, I don't know.  I am not that experienced.  I have had the same issue on other Nix packages that require OpenGL.

### Steps to reproduce

Installed using nix profile add nixpkgs#gitcomet on my openSUSE Slowroll system.
Try to open using command line or launcher.

> gitcomet

### Minimal reproducer
```nix

```
### Expected behaviour

It should run out of the box.

I suspect the gitcomet command needs to actually be a script that runs the command via an OpenGL command instead of being ran directly.

### Screenshots

_No response_

### Relevant log output
```console
0: gitcomet::crashlog::install::{closure#0}
   1: std::panicking::panic_with_hook
   2: std::panicking::panic_handler::{closure#0}
   3: std::sys::backtrace::__rust_end_short_backtrace::<std::panicking::panic_handler::{closure#0}, !>
   4: __rustc::rust_begin_unwind
   5: core::panicking::panic_fmt
   6: gitcomet_ui_gpui::app::open_gitcomet_window::{closure#3}
   7: gitcomet_ui_gpui::app::open_gitcomet_window
   8: gitcomet_ui_gpui::app::run_windowed_app::{closure#0}
   9: <<gpui::app::Application>::run<gitcomet_ui_gpui::app::run_windowed_app::{closure#0}>::{closure#0} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
  10: <gpui_ce_linux::linux::platform::LinuxPlatform<gpui_ce_linux::linux::wayland::client::WaylandClient> as gpui::platform::Platform>::run
  11: gitcomet_ui_gpui::app::run_windowed_app
  12: gitcomet::main
  13: std::sys::backtrace::__rust_begin_short_backtrace::<fn(), ()>
  14: main
  15: __libc_start_call_main
  16: __libc_start_main_alias_2
  17: _start
```
### Additional context

# Environment
GitComet crate: gitcomet
GitComet version: 0.2.3
OS: linux
Arch: x86_64
Crash timestamp (unix ms): 1798035682561
Thread: main
Failure kind: panic
Failure location: crates/gitcomet-ui-gpui/src/app.rs#L565
Failure context: main GPUI window launch
Last UI operation: <no UI operation recorded>
Crash log path: /home/jy549883/.local/state/gitcomet/crashes/pending-startup-report.log

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.8-1-default, openSUSE Tumbleweed-Slowroll, noversion, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
find: '/nix/var/nix/profiles/per-user': No such file or directory

### Notify maintainers

@rachalaraj
@havunen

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
GitHub: https://github.com/NixOS/nixpkgs/issues/606467
