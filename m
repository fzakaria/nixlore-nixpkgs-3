From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Suspend to RAM does not work
Date: Wed, 22 Jan 2020 14:02:53 +0000
Message-ID: <78286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78286
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I recently noticed that my laptop does not sleep when i close the lid. Executing
```console
$ systemctl suspend
```
does not suspend it either.

In both cases, the system seems to sleep for a short moment (about 1 second) and then to wake up.

The screen gets locked, as it should (i am using GDM).

**To Reproduce**

Steps to reproduce the behavior:
```console
$ systemctl suspend
```

**Expected behavior**

Should go to sleep.

**Additional context**

There are other similar issues reported here, but the symptoms seem different.

Update 2021-03-29: **I have discovered that i have an apparently identical issue under Ubuntu** (on the same machine). I do not know if the issue should be reported somewhere else, or if something can be still fixed in NixOS.

**Metadata**

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.13-hardened, NixOS, 19.09.1926.5d6da42cf79 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(alexey): `"nixos-17.03-17.03.1949.78e9665b48f, nixos-17.09-17.09.3238.e984f9e48e1"`
 - channels(root): `"nixos-19.09.1926.5d6da42cf79"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78286
