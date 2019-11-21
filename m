From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grisbi: preferences are never saved
Date: Thu, 21 Nov 2019 21:12:56 +0000
Message-ID: <73880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73880
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Every time I start Grisbi, it welcomes me with:

> This is the first time you use Grisbi, this assistant will guide you through the configuration process. You can change any option later in the configuration window, where many other options are available.

It seems that my settings are not saved anywhere.

When I launch grisbi from a terminal, I get some errors:

```shell
$ grisbi

(grisbi:1830): dconf-WARNING **: 22:02:21.334: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files

(grisbi:1830): dconf-WARNING **: 22:02:21.335: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files

(grisbi:1830): dconf-WARNING **: 22:02:24.369: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files

(grisbi:1830): dconf-WARNING **: 22:02:24.370: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files
```

**To Reproduce**

Install Grisbi
```shell
$ nix-env -i grisbi
```
Launch Grisbi, change any settings in Edit > Preferences and close the application.

Launch again and you are greeting with the first use message.

**Expected behavior**

Settings should be saved and the first time use greeting should only appear on first time use.

**Metadata**

```shell
$ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.84, NixOS, 19.09.1300.08e503bac6d (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(superman): `"home-manager-19.09"`
 - channels(root): `"nixos-19.09.1300.08e503bac6d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73880
