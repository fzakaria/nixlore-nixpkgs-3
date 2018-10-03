From: "bernadinm" <bernadinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: user passwords dont get removed after removing it in configuration.nix
Date: Wed, 03 Oct 2018 21:01:53 +0000
Message-ID: <47813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47813
X-GitHub-Login: bernadinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Testing Nix functional approach and confirming the idempotency of the tool.

### Steps to reproduce

1. Run this configuration.nix:
```
  users.extraUsers.mb =
  {
    isNormalUser = true;
    createHome = true;
    hashedPassword = "$6$<hash>.";
}
```
```
sudo nixos-rebuild switch
```
2. confirm user is created, then remove password
```
  users.extraUsers.mb =
  {
    isNormalUser = true;
    createHome = true;
    #hashedPassword = "$6$<hash>.";
}
```
```
sudo nixos-rebuild switch
```
3. then attempt to modify a file that requires credentials.
```
sudo vim /etc/nixos/configuration.nix
Password:
```
Log in with removed credentials. This should not work. If I remove the user mb entirely and create it without a hashpassword to begin with, this works but that is not ideal.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.71, NixOS, 18.03.133245.d16a7abceb7 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03.133245.d16a7abceb7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47813
