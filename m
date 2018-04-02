From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Containers: private networking broken with linux 4.14 and systemd 238
Date: Mon, 02 Apr 2018 16:03:07 +0000
Message-ID: <38341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38341
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`systemd-nspawn` containers started with `--private-network` (or related options) only see a loopback interface, the desired interface to the host is missing. Same applies to containers created by `nixos-container`.  Problem exists with linux 4.14 and systemd 238. 
With linux 4.9 and systemd 238, container networking looks ok.

See also discussion in https://github.com/NixOS/nixpkgs/commit/6b9771e4a

/cc @fpletz @vcunat 

### Steps to reproduce

Any of these: 
- `nix-build nixos/tests/containers-imperative.nix` fails, container complains about missing `host0` interface
- Try to start a container created by `nixos-container create foo`.
- manual tests with `systemd-nspawn -n`  show only loopback interface in container.


## Technical details

18.03pre131587.b6ddb9913f2.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38341
