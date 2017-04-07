From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nvidia, Bumblebee, Hybrid Graphics, Nothing Working on NixOS 17.03
Date: Fri, 07 Apr 2017 14:40:19 +0000
Message-ID: <24711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24711
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Nvidia or bumblebee not working on 17.03, hybrid graphics.
Not mentioning Nvidia works fine, but it isn't using my sweet Nvidia GPU, which is not great.
Would like to use Nvidia alone, or with bumblebee, or however I can get Nvidia to work.

### Steps to reproduce

Try enabling [ "nvidia" ] with no luck
Try enabling bumblee as true, with no luck
Try enabling both with no luck
Try enabling both with [ "intel" "nvidia" ] no luck
Try enabling only [ "intel" "nvidia" ] and disable bumblebee, no luck
Try "workaround for using NVIDIA Optimus without Bumblebee" from options page with no luck, in all configs listed above
Try with hardware.bumblebee.connectDisplay = true; no luck
Try with hardware.bumblebee.driver = "nvidia"; no luck

## Technical details

ASUS GL551VW-DS71 (aka G551)
Intel Core i7-6700HQ Mobile Processor (4x 2.6GHz/6MB L3 Cache)
256GB SanDisk X400 SSD - Read: 540MB/s, Write: 340MB/s
Integrated Intel HD Graphics 530
NVIDIA GeForce GTX 960M - 4GB
16GB [8GB x 2] 2133MHz DDR4 SO-DIMM Laptop Memory

journalctl -xe logs continue to present with issues at X, stating that Nvidia cannot find a monitor, cannot find a screen, etc. nvidia-settings can also not find a default display. I am assuming that Nvidia is not generating a configuration and presenting that to X, or vice versa, or that it cannot find the correct file.

* System: NixOS 17.03
* Nix version: 1.11.8
* Nixpkgs version: 17.03.889.9626bc7db7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24711
