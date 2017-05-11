From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enabling NetworkD doesn't appear to symlink the resolv.conf
Date: Thu, 11 May 2017 14:56:29 +0000
Message-ID: <25706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25706
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently enabled networkd, and I found that `/etc/resolv.conf` is missing (it has been converted to a backup file). The arch wiki says that when using systemd-networkd, to maintain compatibility with applications expecting `/etc/resolv.conf`, there should be a symlink:

```
ln -s /run/systemd/resolve/resolv.conf /etc/resolv.conf
```

Without this file, some applications refuse to run or build. For example building nodePackages.tern fails because one of the dependencies expects there to be `/etc/resolv.conf`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25706
