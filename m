From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxHeaders: Document upgrade policy
Date: Sun, 26 Apr 2020 21:46:56 +0000
Message-ID: <86084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86084
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On `release-20.03`,

https://github.com/NixOS/nixpkgs/blob/9137f05564eb50cc6f7042039aa9549a2e6e2340/pkgs/os-specific/linux/kernel-headers/default.nix#L76

uses `4.19.16` when the default kernel on 20.03 is much newer (5.4).

Is that intended?

This way, software that depends on `linuxHeaders` certainly cannot see all the new flags that new kernels provide (I found that by missing `FAN_CREATE` from fanotify).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86084
