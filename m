From: "yuchangyuan" <yuchangyuan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: When enable private network, NixOS container fail to start if hostname too long
Date: Wed, 25 May 2016 00:31:45 +0000
Message-ID: <15682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15682
X-GitHub-Login: yuchangyuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The container will fail to start if hostname too long and privateNetwork = true.  Due the length limitation of network interface name, final created veth device name will not match "ve-$hostname", so cause container fail to start. I think we should check hostname length and warn user when this happen. 
### Steps to reproduce

Create any container on a machine which networking.hostName no less than 13 character, and enable private network.
## Technical details
- System: 16.03.836.aff03ae (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.03.836.aff03ae

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15682
