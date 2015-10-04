From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pcre depends on gcc, increasing the closure size of otherwise small packages by 3-5x
Date: Sun, 04 Oct 2015 23:33:53 +0000
Message-ID: <10232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10232
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-store -q --tree /nix/store/05j39n1rg4cfjwspb60gvr36j2k58b0r-nginx-1.8.0  | grep gcc -B6
+---/nix/store/rgfqh21a4sv0vq75pckd355chfqxbyrg-pcre-8.37
|   +---/nix/store/hd6km3hscbgl2yw8nx7lr5z9s8h89p04-glibc-2.21 [...]
|   +---/nix/store/i9nn1fkcy95dzf0hb9wi8gbkid3iw1sa-gcc-4.9.3
|   |   +---/nix/store/5l472kj6h5zvccpzp0zcdpc1w2njfd58-linux-headers-3.12.32 [...]
|   |   +---/nix/store/hd6km3hscbgl2yw8nx7lr5z9s8h89p04-glibc-2.21 [...]
|   |   +---/nix/store/31w31mc8immhpnmxvcl4l0fvc3i5iwh0-zlib-1.2.8 [...]
|   |   +---/nix/store/i9nn1fkcy95dzf0hb9wi8gbkid3iw1sa-gcc-4.9.3 [...]
```

On a normal system this doesn't matter too much but on VMs and docker containers it makes quite a difference.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10232
