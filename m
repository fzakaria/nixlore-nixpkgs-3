From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SSSD's depedency on NSCD should be optional or maybe removed
Date: Mon, 30 Apr 2018 17:23:39 +0000
Message-ID: <39733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39733
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It seems it's not recommenced to use NSCD with SSSD:

> SSSD is not designed to be used with the NSCD daemon. Even though SSSD does not directly conflict with NSCD, using both services can result in unexpected behavior, especially with how long entries are cached.

https://access.redhat.com/documentation/en-us/red_hat_enterprise_linux/6/html/deployment_guide/usingnscd-sssd

Right now with the current [nixos/modules/services/misc/sssd.nix](https://github.com/NixOS/nixpkgs/blob/4aa5504aa3b543d2212385ee82dc58a54ad1f9d4/nixos/modules/services/misc/sssd.nix) it's not possible to disable NSCD.

https://github.com/NixOS/nixpkgs/blob/4aa5504aa3b543d2212385ee82dc58a54ad1f9d4/nixos/modules/services/misc/sssd.nix#L47

also because of the NSS dependency:

https://github.com/NixOS/nixpkgs/blob/4aa5504aa3b543d2212385ee82dc58a54ad1f9d4/nixos/modules/config/nsswitch.nix#L69

I'm using SSSD to log in using Active Directory. It seems to work fine without NSCD.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.37, NixOS, 18.03.git.eac5319 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.1`
 - channels(bidon): `""`
 - channels(root): `"nixos-18.03, nixos-unstable-18.09pre138687.1b1be29bf82"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39733
