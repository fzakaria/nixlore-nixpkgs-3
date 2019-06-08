From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: displaylink: broken on xorg.server > 1.19.6
Date: Sat, 08 Jun 2019 19:45:58 +0000
Message-ID: <62871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62871
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Displaylink is broken as of b981b8e0feffbc12baa68294bb3a291c2f96cffe, which updates xorg.server to be 1.20.3.

This is a known issue both on the evdi driver (part of DisplayLink) - https://github.com/DisplayLink/evdi/issues/133 and on the official website https://support.displaylink.com/knowledgebase/articles/1181623-displaylink-ubuntu-driver-after-recent-x-upgrades .

I have tried applying the fix the suggest on there site 
```
services.xserver.config = 
  ''
    Section "Device"
      Identifier "DisplayLink"
      Driver "modesetting"
      Option "PageFlip" "false"
    EndSection  
  '';
```

But that still does not fix the problem, the only solution I have gotten to work is downgrading to 1.19.6.

I have tried running the latest version of evdi (1.6.1) and Dispalylink (5.1.26), but that still does not solve the problem.


### Steps to reproduce
-


## Technical details
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

Currently running on 19.03 using commit 00322ccb73ed5d5204b7d9e4fad41573337f1470 on nix-channels nixos-19.03.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62871
