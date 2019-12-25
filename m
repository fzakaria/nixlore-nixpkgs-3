From: "neirenoir" <neirenoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam: "Halo: The Master Chief Collection" fails to run on Proton
Date: Wed, 25 Dec 2019 23:45:48 +0000
Message-ID: <76516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76516
X-GitHub-Login: neirenoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
While Steam and Proton can launch and execute "Halo: The Master Chief Collection", the game can't get past the title screen due to a nondescriptive Xbox Live sign in error textbox.

**To Reproduce**
Steps to reproduce the behavior:
1. Launch "Halo: The Master Chief Collection" with Proton 4.11-10 or newer
2. Wait for the title screen

**Expected behavior**
While the game still has some problems similar to this one even in Windows, it should be able to log into Xbox Live and get past the title screen.

**Additional context**
I suspect this may have to do with GnuTLS and chrootenv/Steam Runtime: the Proton patch notes specify you need gnutls newer than 3.5.4 or the Steam Beta client (which I have), and the console logs spews a "GnuTLS error: GnuTLS internal error" message. I think this issue may be due to the fact that the chrootenv script doesn't include GnuTLS, so it may be depending on the gnutls version included in the Steam Runtime, which may have been updated for the Steam Beta client, but not in our repos. The solution would be to update the Steam Runtime libraries to the Steam Beta runtime, or include gnutls into the environment.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.6, NixOS, 20.03pre206438.a06925d8c60 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre206438.a06925d8c60"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76516
