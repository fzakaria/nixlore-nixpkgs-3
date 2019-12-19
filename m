From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Container network interfaces dependency loop
Date: Thu, 19 Dec 2019 15:37:41 +0000
Message-ID: <75951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75951
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be able to view this problem through a more concrete lens, I have the following situation:

- I have a VPN service which requires internet access to download some configuration files (at least on the first start)
- I am running this in a container
- a container is not up until its services are up (?)
- (the problem is here!) the host does not enable the host side veth until the container is up, in a post-script, see: https://github.com/NixOS/nixpkgs/blob/c3b0e1268a3786b0ec00f1bd6accca5b1d57d550/nixos/modules/virtualisation/containers.nix#L198
- if the host side veth is not configured the container has no internet

Therefore, the vpn cannot download the configuration files until the vpn is up, contradiction.

~~I did a dirty hack of just dumping the postscript into the prescript so the interface is brought up properly on time, and this seems to work~~ (did it in the wrong place, don't have a solution yet) - but is there a better solution? Will pre-activating the interface break anything? Is there some refactoring possible in the above linked implementation?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75951
