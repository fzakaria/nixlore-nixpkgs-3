From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Introducing services.acme.email encourages setups which potentially leak security information
Date: Sun, 19 Apr 2020 05:55:51 +0000
Message-ID: <85534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85534
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

With the replacement of simp_le with lego (#77578), the new, required `services.acme.email` option was introduced. I suspect that many NixOS admins don't have a email address readily suitable for this option, especially when they maintain several servers for different purposes/organizations; creating and maintaining such email address(es) is non-trivial. (At least, the statement above is true for me.)

So, without having an obvious value for this option, a certain percentage of admins will put dummy values like `foo@example.com` or `foo@bar.com` there, to get it out of the way. This is a problem because potentially sensitive information (expiration notices) is sent to this email address, and, moreover, this email address is said to allow to recover access to the account (whatever it means).

### Steps to reproduce

1. Use ACME certificate in a 19.09 system.
2. Try to switch to master/unstable/20.03.
3. Be challenged with the requirement to specify the email address for ACME.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.32, NixOS, 20.09pre221706.b61999e4ad6 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.09pre221706.b61999e4ad6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85534
