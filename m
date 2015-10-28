From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tmp.mount should not be started on `nixos-rebuild switch`
Date: Wed, 28 Oct 2015 14:44:27 +0000
Message-ID: <10670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10670
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After adding `boot.tmpOnTmpfs = true;` to my configuration and running `nixos-rebuild switch`, my /tmp was mounted with a tmpfs by starting the new systemd mount.

I think this should not be a done at runtime, but instead be activated on next boot.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10670
