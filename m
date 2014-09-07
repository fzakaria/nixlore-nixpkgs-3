From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 'Grub devices must be absolute paths' breaks Linode
Date: Sun, 07 Sep 2014 13:22:44 +0000
Message-ID: <3996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3996
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

c6bd6d6d89abee84d08f12786086ef9e4ccd0860 breaks Linode setup [1]:

```
  boot.loader.grub = {
    enable = true;
    version = 1;
    extraPerEntryConfig = "root (hd0)";
    device = "nodev";
  };
```

[1] https://nixos.org/wiki/Install_NixOS_on_Linode

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3996
