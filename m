From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] nixos/loolwsd: init - LibreOffice/Collabora Online
Date: Thu, 09 Jan 2020 18:02:05 +0000
Message-ID: <77383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77383
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds LibreOffice Online service which can be integrated into Nextcloud for collaborative document editing.

It also adds [Collabora Online CODE](https://www.collaboraoffice.com/code/) service which is a LibreOffice Online variant that is intended to be more stable and has available commercial support. Originally it was not my intention to package both but it's what I ended up with during the quest for reliable service, even got permission from Collabora to package it. **Question for reviewers: should NixOS ship both packages or just the upstream one (LibreOffice Online)?** The downside to adding Collabora Online is that it adds third LibreOffice variant to eat Hydra compute resources.

There are three parts:
* `libreoffice-online` package that provides websocket daemon interfacing with LibreOffice API, and javascript frontend that can talk to the daemon
* NixOS module for running the daemon with optional nginx reverse proxy
* (optional) `collabora-office` package, a third variant of LibreOffice, and `collabora-online` which is the `libreoffice-online` package built from different git branch and against the `collabora-office` package

[Rendered part of NixOS manual describing setup with NextCloud](https://lool.b42.cz/nixos-manual/index.html#module-services-nextcloud-office-suite)

###### Motivation for this change

Self-hosted collaborative document editing on NixOS.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is  > b up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### TODO
- [x] [crash on Insert > Image](https://bugs.documentfoundation.org/show_bug.cgi?id=129894)
- [x] [crash on Download As PDF](https://bugs.documentfoundation.org/show_bug.cgi?id=129895)
- [x] add setup instructions to Nextcloud module documentation
  - document that *Insert > Image* does not work with self-signed certificate
- [x] font file build grep hack
- [x] speed up chroot initialization
  - `LO_PATH` cannot be hardlinked because it points to /nix/store (cross-device, different owner), also it's set at compile time
  - try to minimize the closure copied to `/var/lib/lool/systemplate`
- [x] enable systemd sandboxing options
- [x] set `DICPATH` to point to hunspell dictionaries
- [ ] build underlying libreoffice-core with unnecessary features disabled (e.g. gui)
- [ ] tests are disabled
- [x] check with Collabora wrt trademark compliance
  > From: Jan Holesovsky &lt;kendy at collabora dot com&gt;
  > I confirm it is OK to use the Collabora name for the CODE NixOS
  > packages, provided that
  > 
  > * you keep the limits on the documents & connections, and
  > * you use the CODE branding for the builds

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77383
base-commit: d211397507f5321d53fc6bf9282adb5aed5909ca
