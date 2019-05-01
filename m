From: "aeat" <aeat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-env -i openshift # no derivations - on non NixOS system (ubuntu 16.04 LTS)
Date: Wed, 01 May 2019 09:07:56 +0000
Message-ID: <60609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60609
X-GitHub-Login: aeat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
nix-env -iA nixpkgs.openshift  works
but not 

nix-env -i openshift
error: selector 'openshift' matches no derivations

never the less it is in the pkg search 
nixpkgs.minishift               minishift-1.33.0
nixpkgs.openshift               openshift-origin-3.11.0
nixpkgs.redshift                redshift-1.12

No issues with minishift and redshift.

### Steps to reproduce
execute 
nix-env -i openshift 
on non NixOS system like ubuntu 16.04 LTS

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.13.0-26-generic, Ubuntu, 16.04.6 LTS (Xenial Xerus)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(ug): `"nixpkgs-19.09pre177683.5d09420337f"`
 - nixpkgs: `/home/ug/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60609
