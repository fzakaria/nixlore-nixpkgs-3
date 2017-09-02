From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] chrome-gnome-shell: refactor
Date: Sat, 02 Sep 2017 04:43:03 +0000
Message-ID: <28882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28882
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The native connector requires a D-Bus service. For firefox it is also necessary to enable the host connector, for example by setting `nixpkgs.config.firefox.enableGnomeExtensions` to `true`.

<del>

Unfortunately, it still does not work because the browsers require manifest files, [Chromium](https://developer.chrome.com/extensions/nativeMessaging) in `/etc/chromium/native-messaging-hosts` and [Firefox](https://developer.mozilla.org/en-US/Add-ons/WebExtensions/Native_messaging) in `/usr/lib64/mozilla/native-messaging-hosts`.

One way to make it work is to copy the files to local folder:
```bash
# Firefox
mkdir ~/.mozilla/native-messaging-hosts
cp $(dirname $(readlink -f $(which chrome-gnome-shell)))/../lib/mozilla/native-messaging-hosts/org.gnome.chrome_gnome_shell.json ~/.mozilla/native-messaging-hosts
# Chromium
mkdir ~/.config/chromium/NativeMessagingHosts
cp $(dirname $(readlink -f $(which chrome-gnome-shell)))/../etc/chromium/native-messaging-hosts/org.gnome.chrome_gnome_shell.json ~/.config/chromium/NativeMessagingHosts
```
</del>

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @dyrnade

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28882
base-commit: bba9f874b32ec7abf04d66a9c2499911e5daf5d9
