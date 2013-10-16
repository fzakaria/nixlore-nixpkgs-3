From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Partitioning test fails randomly
Date: Wed, 16 Oct 2013 09:54:54 +0000
Message-ID: <1080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1080
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For instance, http://hydra.nixos.org/build/6496697 dies at:

```
machine# Running... mdadm --stop /dev/md/0
machine# kernel[1070]: [ 50.191688] md: md0 still in use.
machine# mdadm: failed to stop array /dev/md/0: Device or resource busy
machine# Perhaps a running process, mounted filesystem or active volume group? 
```

@aszlig Any ideas? My guess is that nixpart should do `mdadm -W` somewhere to wait for the array to sync.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1080
