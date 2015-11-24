From: "tilmans" <tilmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mounting vboxsf filesystem always mounts for root, ignores uid option
Date: Tue, 24 Nov 2015 09:10:18 +0000
Message-ID: <11238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11238
X-GitHub-Login: tilmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to mount a Virtualbox shared folder into my NixOS with the following settings:

```
fileSystems."/virtualbox" = {
  fsType = "vboxsf";
  device = "tschlenk";
  options = "rw,uid=1000,gid=100";
};
```

As a result I get a mount at `/virtualbox` with 700 for root/root. Trying the same via mount gives me the expected result:

```
sudo mount -t vboxsf -o rw,uid=1000,gid=100 tschlenk /mnt
```

This will mount to `/mnt` with 700 for tschlenk/users (user id 1000, group id 100).

These are my first tests of NixOS an maybe I'm just missing a dependency here between user definition and permission?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11238
