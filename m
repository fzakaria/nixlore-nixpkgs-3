From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SSH substituter with nologin as shell should not result in serialized integer error
Date: Sun, 18 Mar 2018 00:23:31 +0000
Message-ID: <37287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37287
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When the user of the SSH connection used by the SSH substituter does not have a shell configured it defaults to `nologin`, which causes the following error:
```
error: serialised integer 7161674624452356180 is too large for type 'j'
```
Which actually is the decimal representation of the first few letters of the following error reported by `nologin` (thanks @cleverca22 for figuring that out).
```
This account is currently not available.
```
Since with the release of Nix 2.0 it has become easy to setup a SSH substituter, so I expect that more people might run into this problem. I know of at least another that reported it on the IRC.

Instead of the serialized integer error it should just have reported the actual error, or at least it should have given a more specific error about the response being bogus.

### Steps to reproduce

Forget to set `users.users.<name>.shell` for the user of the SSH substituter connection.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.4.116, NixOS, 17.09.git.4daffb9 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0` (from nixos-unstable around 5 Mar)
 - channels(root): `""`
 - channels(matthijs): `""`
 - nixpkgs: `/wheel/fork/nixpkgs` (nixos-17.09 around 22 Feb)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37287
