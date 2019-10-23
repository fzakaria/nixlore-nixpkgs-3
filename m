From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [19.09] chromium: 77.0.3865.120 -> 78.0.3904.70
Date: Wed, 23 Oct 2019 06:10:15 +0000
Message-ID: <71772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71772
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Backport #71749 to 19.09

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Tested stable: YouTube, audio output, Octane 2.0, WebGL, Widevine all OK
I've been using stable for many hours and haven't seen any regressions.

Tested dev: GPU acceleration not OK; YouTube, audio output OK, Widevine FAIL (still need an updated patch for 79+)
dev GPU problems:
```
[20799:20799:1023/052939.953409:ERROR:gl_implementation.cc(282)] Failed to load /nix/store/z7w4yqr1npwbdl0s7bfckg1myz97ph3i-chromium-unwrapped-79.0.3941.4-wv/libexec/chromium/libGLESv2.so: /nix/store/z7w4yqr1npwbdl0s7bfckg1myz97ph3i-chromium-unwrapped-79.0.3941.4-wv/libexec/chromium/libGLESv2.so: cannot open shared object file: No such file or directory
[20799:20799:1023/052939.954535:ERROR:viz_main_impl.cc(180)] Exiting GPU process due to errors during initialization
[20821:20821:1023/052940.129480:ERROR:gpu_channel_manager.cc(397)] ContextResult::kFatalFailure: Failed to create shared context for virtualization.
```
###### Notify maintainers

cc @bendlas

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71772
base-commit: 8d8277e000917fbae55793470d5543c4fd469460
