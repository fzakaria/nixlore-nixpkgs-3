From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Streamline DPI settings
Date: Thu, 18 May 2017 13:47:28 +0000
Message-ID: <25892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25892
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently we use it to set default X fonts DPI equal to screen DPI. It's needed
to make GTK3 use system DPI: #25023.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Several questions that arise because of this patch:

1. Currently we have `fonts.fontconfig.dpi` and `services.xserver.dpi` options. Are there any cases where they can differ? Maybe we want to drop one of them to make this uniform?
2. What option should take priority? I'm not sure what happens if we have one default DPI in fontconfig and one in `/etc/X11/Xresources`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25892
base-commit: 7ab1f26bd41853f9c76a5d394871777cf8f41e4a
