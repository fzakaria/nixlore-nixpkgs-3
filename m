From: "Skyfold" <Skyfold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ssh "packet_write_wait: Connection to <host> port: Broken pipe"
Date: Fri, 17 May 2019 12:57:22 +0000
Message-ID: <61632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61632
X-GitHub-Login: Skyfold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Try to ssh with `OpenSSH_7.9p1, OpenSSL 1.0.2q  20 Nov 2018` into any box, authentication succeeds, but then it fails with: "packet_write_wait: Connection to <host> port: Broken pipe".

I have tried running that ssh without any config (`-F /dev/null`), adjusting timeout settings, removing global `ssh_config` and installing OpenSSH_7.9p1 from nixpkgs instead of the one from nixos. I have no idea what is causing the issue. At the same time, I can ssh into those hosts from another computer.

My current solution is to downgrade to `OpenSSH_7.7p1, OpenSSL 1.0.2p  14 Aug 2018` which works as expected.

Downgrade with: `nix-env -f https://github.com/NixOS/nixpkgs/archive/18.09.tar.gz -iA openssh`

### Steps to reproduce

ugrade to NixOS 19.03 (koi) and `sudo nixos-rebuild --upgrade switch`. Then try to use ssh.

## Technical details

The output of `ssh -vvv -F /dev/null -i <path to key> <user@host>`
```
Authenticated to <host> ([<host>]:<port>).
debug1: channel 0: new [client-session]
debug3: ssh_session2_open: channel_new: 0
debug2: channel 0: send open
debug3: send packet: type 90
debug1: Requesting no-more-sessions@openssh.com
debug3: send packet: type 80
debug1: Entering interactive session.
debug1: pledge: network
debug3: receive packet: type 80
debug1: client_input_global_request: rtype hostkeys-00@openssh.com want_reply 0
debug3: receive packet: type 91
debug2: channel_input_open_confirmation: channel 0: callback start
debug2: fd 3 setting TCP_NODELAY
debug3: ssh_packet_set_tos: set IP_TOS 0x48
debug2: client_session2_setup: id 0
debug2: channel 0: request pty-req confirm 1
debug3: send packet: type 98
debug2: channel 0: request shell confirm 1
debug3: send packet: type 98
debug2: channel_input_open_confirmation: channel 0: callback done
debug2: channel 0: open confirm rwindow 0 rmax 32768
debug3: send packet: type 1
packet_write_wait: Connection to <host> port: Broken pipe
```
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.1.2, NixOS, 19.03.172627.c21f08bfedd (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03.172627.c21f08bfedd"`
 - channels(kusanagi): `"nixpkgs-19.03pre169108.36f31600749"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/kusanagi/channels/nixpkgs/nixpkgs/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61632
