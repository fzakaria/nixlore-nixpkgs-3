From: "locdtm" <locdtm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GCE bootstrap image still weighs in at 100 GB
Date: Sun, 13 Aug 2017 18:49:55 +0000
Message-ID: <28243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28243
X-GitHub-Login: locdtm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a follow-up issue to #24360. Basically, images are still humongous.

```
$ gsutil cat gs://nixos-cloud-images/nixos-image-17.03.1082.4aab5c5798-x86_64-linux.raw.tar.gz | tar tvz
-rw-r--r-- nixbld/nixbld 107374182400 2017-05-02 12:51 disk.raw
```

The image is newer than the merge to `master`, so something clearly went wrong here. Were the images rebuilt with the old `diskSize` still in `nixpkgs-channels`? Or did that not even matter, and something else entirely is to blame?

An SSD-backed persistent disk created with that large an image costs $17 every month.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28243
