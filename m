From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: blkid from busybox is not what we want
Date: Thu, 30 Apr 2015 07:16:47 +0000
Message-ID: <7641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7641
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

blkid from busybox is not what we want in `stage-1-init.sh`:

```
# /nix/store/imi3lkcwbk4cqxyd7wrr33dchc6hby05-busybox-1.22.1/bin/blkid -o value -s TYPE /dev/disk/by-label/nixos
/dev/disk/by-label/nixos: LABEL="nixos" UUID="c736f2ae-5595-4d80-95c1-7c5eac3d67ff"

# /nix/store/6h06ligy8klbww40b1jcb2lpfjaj0ppr-util-linux-2.26/bin/blkid -o value -s TYPE /dev/disk/by-label/nixos
ext4
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7641
