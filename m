From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/wireguard: should use WG_ENDPOINT_RESOLUTION_RETRIES
Date: Fri, 31 May 2019 08:02:25 +0000
Message-ID: <62288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62288
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In https://github.com/NixOS/nixpkgs/pull/61971 there was an option introduced that indefinitely tries to restart the wireguard service until all
peer hostnames are resolved. Instead it should use `WG_ENDPOINT_RESOLUTION_RETRIES`
as introduced by 
https://git.zx2c4.com/WireGuard/commit?id=a1a1c1723b6423e43d71cfa52862fad9bbcd265b
instead. This feature will be available in the next snapshot release of wireguard.
cc @sjau @Ma27 @zx2c4

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62288
