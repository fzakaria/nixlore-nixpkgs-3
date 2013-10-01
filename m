From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium: can not find VDPAU
Date: Tue, 01 Oct 2013 13:26:58 +0000
Message-ID: <1030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1030
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem:
- some websites weren't opening
- chromium emitting `Failed to open VDPAU backend libvdpau_nvidia.so: cannot open shared object file: No such file or directory`

Solution:

Once I set `xserver.vaapiDrivers = [ pkgs.vaapiIntel ];`, the problem was gone. We should probably handle this more transparent or write down a good wiki article. Suggestions?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1030
