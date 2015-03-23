From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Does the EC2 image builder need to run in a VM?
Date: Mon, 23 Mar 2015 19:38:39 +0000
Message-ID: <6956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6956
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently `amazon-image.nix` contains

``` nix
      pkgs.vmTools.runInLinuxVM (
```

but only seems to be doing simple mount and copy operations inside it. It seems like it would be a bit simpler if there were no VM in the picture, but I'm probably missing something.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6956
