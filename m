From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: removing linux kernel config option gives error: option not set correctly: CGROUP_WRITEBACK (wanted 'n', got 'y')
Date: Fri, 27 Mar 2020 09:45:22 +0000
Message-ID: <83480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83480
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nixos.wiki/wiki/Linux_kernel shows how to add linux kernel
config options, e.g.:

  boot.kernelPatches = [ {
    name = "crashdump-config";
    patch = null;
    extraConfig = ''
            CRASH_DUMP y
          '';
    } ];

however, setting an option to n does not work:

  boot.kernelPatches = [{
    name = "nilfsfix-config";
    patch = null;
    extraConfig = ''CGROUP_WRITEBACK n'';
  }];

gives the following error:

   option not set correctly: CGROUP_WRITEBACK (wanted 'n', got 'y')

Is it possible to remove linux kernel config option?

nixos 19.09.2284.bf7c0f0461e (Loris) x86_64

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83480
