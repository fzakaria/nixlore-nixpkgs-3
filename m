From: "dayflip" <dayflip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Long startup and shutdown on 20.03 BETA
Date: Sun, 23 Feb 2020 07:31:25 +0000
Message-ID: <80871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80871
X-GitHub-Login: dayflip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Very slow boot. And hang on shutdown. something about waiting for rngd

**To Reproduce**
Steps to reproduce the behavior:
Change channel to 20.03 BETA
update channel: nix-channel --update
nixos-rebuild switch --upgrade
boot.kernelPackages = pkgs.linuxPackages_latest;

**Expected behavior**
Be able to boot in under 30sec. And shutdown without hangs.

**Screenshots**
![sss](https://user-images.githubusercontent.com/16393032/75105589-83be4780-55d2-11ea-8c90-5b0275912428.png)
![sssb](https://user-images.githubusercontent.com/16393032/75105592-891b9200-55d2-11ea-8272-154e9e5cfb76.png)

**Additional context**
After login from sddm. I'm still waiting for gui to start. login to awesome window manager.
All my partition are on nvme m.2 ssd. 
I was not having this issue on 19.09. With the same setup.
One other thing I notice. I can only used reboot and shutdown now in root. was not the case in 19.09.

**Metadata**
- system: `"x86_64-linux"`
 - host os: `Linux 5.5.5, NixOS, 20.03beta216.d31e383c44e (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03beta216.d31e383c44e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80871
