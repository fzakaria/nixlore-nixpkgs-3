From: "Th0rgal" <Th0rgal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Set main screen
Date: Sun, 05 Jan 2020 17:36:05 +0000
Message-ID: <76992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76992
X-GitHub-Login: Th0rgal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Hello, I am using nixos with i3-gaps and lightdm. When I start my computer I have the login textbox on my right screen while my left one is the main.
Here is how I define my main screen:
```
  # Define main screen
  services.xserver.screenSection = "Monitor \"multihead3\"";
  services.xserver.xrandrHeads = [  { output = "HDMI-0"; primary = true; } "DP-0" ];
```
According to xrandr it should work:
https://zupimages.net/up/20/01/e32g.png

**To Reproduce**
Steps to reproduce the behavior:
Define your primary screen like I did in your nixos configuration.

**Expected behavior**
When lightdm starts you should get the login screen on your main screen. Then when it starts i3 you should get your cursor on your main screen.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.6, NixOS, 19.09.1693.eab4ee0c27c (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1693.eab4ee0c27c"`
 - channels(thomas): `"home-manager-19.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76992
