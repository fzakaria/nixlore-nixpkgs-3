From: "wlhlm" <wlhlm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenVPN not working inside container
Date: Sat, 17 Sep 2016 21:31:54 +0000
Message-ID: <18708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18708
X-GitHub-Login: wlhlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

OpenVPN inside a container fails to start with:

```
ERROR: Cannot open TUN/TAP dev /dev/net/tun: Operation not permitted (errno=1)
```
### Steps to reproduce
1. Start container with OpenVPN enabled
2. Wonder that OpenVPN isn't actually running
3. Check journal
## Technical details

It looks like NET_ADMIN capability is missing in order for OpenVPN to manipulate the TUN device.
- System: 17.03pre91207.2b0eace (Gorilla)
- Nix version: nix-env (Nix) 1.11.4
- Nixpkgs version: 17.03pre91207.2b0eace

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18708
