From: "sgraf812" <sgraf812@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't start X11 in Hyper-V VM because "no screen detected"
Date: Sun, 10 Mar 2019 20:22:22 +0000
Message-ID: <57290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57290
X-GitHub-Login: sgraf812
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a screenshot of my X.log: https://usercontent.irccloud-cdn.com/file/P368XbTL/X.log.png

I added a RemoteFX Graphics Card to my Hyper-V machine config, to no avail. I played around with the hypervGuest module, but it had no effect.

When I asked around on #nixos, someone suggested a fix for this: I had to add `services.xserver = { modules = [ pkgs.xorg.xf86videofbdev ]; videoDrivers = [ "hyperv_fb" ]; };` and now all is well. The question is: Couldn't hypervGuest do this automatically for me?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57290
