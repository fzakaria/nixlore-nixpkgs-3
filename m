From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildinput inconsistent treating of nested lists
Date: Mon, 29 Apr 2019 22:54:31 +0000
Message-ID: <60442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60442
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
If buildInputs is given a list that contains list e.g.
`buildInputs = [ [a] b c ]`
it sometimes successfully passes in the inputs and sometimes doesn't
i have seen this occur in cases such as
`buildInputs = [ a b ] ++ lib.optional buildDocs [ builddocdep ]`
(although this is probably incorrect I expect it may happen a couple of times in nixpkgs)

### Steps to reproduce
- clone nixpkgs repository
- run `nix-build -A grim`
- It builds
- go into the repository and change buildInputs in grim to 
```
  buildInputs = [
    [cairo]
    libjpeg
    wayland
    wayland-protocols
  ];
```
- build fails with something like this https://gist.github.com/alexarice/0028eb89577489d5c15ffd07e8e9ddec#file-grim-build-singleton-cairo
- change build inputs to this
```
  buildInputs = [
    cairo
    libjpeg
    [wayland]
    wayland-protocols
  ];
```
- build succeeds with something like this https://gist.github.com/alexarice/0028eb89577489d5c15ffd07e8e9ddec#file-build-with-wrapped-wayland

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.36, NixOS, 19.09pre177249.dfd8f84aef1 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(alex): `""`
 - channels(root): `"nixos-19.09pre177249.dfd8f84aef1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60442
