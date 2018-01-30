From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SSH does not recognise RemoteCommand directive in config file
Date: Tue, 30 Jan 2018 16:41:01 +0000
Message-ID: <34427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34427
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
According to [the release notes](https://www.openssh.com/txt/release-7.6) SSH recognises the `RemoteCommand` directive since version 7.5. Using this, however, throws the following error:

`.ssh/config: line 24: Bad configuration option: remotecommand`
`.ssh/config: terminating, 1 bad configuration options`

On Arch Linux, using SSH 7.6, this option works fine.

### Steps to reproduce

Add the following to `.ssh/config`:

`RequestTTY Force`
`RemoteCommand watch "date"`

And then run `ssh localhost`. The expected behaviour is to get an SSH session with the watch command, but on NixOS this gives the aforementioned error.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.15, NixOS, 17.09.2875.c2b668ee726 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2875.c2b668ee726"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34427
