From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: regression: thunderbird + enigmail not able to interact with gpg agent due to non-gui pinentry
Date: Mon, 04 Nov 2019 07:03:52 +0000
Message-ID: <72765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72765
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Attempting to use thunderbird + enigmail to send an email gives this error message:

> Your GnuPG installation is configured to use the console for pinentry. However, when using Enigmail you need a graphical version of pinentry.

> This is a system setup or configuration error that prevents Enigmail from working properly and cannot be fixed automatically.

> We strongly recommend that you consult our support web site at https://enigmail.net/faq.

**To Reproduce**

1. 
```nix
  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };
```
2. install thunderbird and enigmail
3. set up a gpg key in your .gnupg/ directory
3. send an email with a signature

**Expected behavior**
gui based pinentry pops up, type in gpg key password, email is sent



**Screenshots**
![Screenshot_2019-11-04_02-00-48](https://user-images.githubusercontent.com/106511/68103956-f8943700-fea6-11e9-8eb7-6b93683f904a.png)

**Additional context**
Related: https://github.com/NixOS/nixpkgs/issues/72597#issuecomment-549217306

This is a regression from the previous unstable revision that I was running. I will be happy to provide that version info if someone tells me the command to run on my system to list the previous derivations.

As an additional clue, when I use signed git commits, the gui window pinentry no longer shows up; instead it is a terminal-based one.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.8, NixOS, 20.03pre199897.471869c9185 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre199897.471869c9185"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72765
