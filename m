From: "nomelif" <nomelif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam fails to update because it can't download relevant files
Date: Mon, 04 May 2020 09:34:07 +0000
Message-ID: <86749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86749
X-GitHub-Login: nomelif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Steam doesn't install, seems to try to download a file that is no longer hosted. Specifically, it tries to download this:

```
http://repo.steampowered.com/steamrt/pool/main/z/zenity/zenity-common_3.4.0-0ubuntu4+steamrt2+srt6_all.deb
```

While looking at the repo the current file seems to be:

```
zenity-common_3.4.0-0ubuntu4+steamrt3+srt1_all.deb
```

**To Reproduce**
This happened when I tried to update to 20.03. I ran:

```
# nix-channel --add https://nixos.org/channels/nixos-20.03 nixos
# nixos-rebuild switch --upgrade
```

I have a steam.nix file that contains the following:

```
{ config, pkgs, ...}:

{

  environment.systemPackages = with pkgs; [

steam (steam.override { withPrimus = true; extraPkgs = pkgs: [mono gtk3 gtk3-x11 libgdiplus zlib bumblebee glxinfo]; nativeOnly = true; withJava = true;}).run

  ];

  hardware.opengl.driSupport32Bit = true;
  hardware.opengl.extraPackages32 = with pkgs.pkgsi686Linux; [ libva ];
  hardware.pulseaudio.support32Bit = true;
}
```

**Expected behavior**
Steam should upgrade.

**Additional context**
My guess is that this has something to do with the steam runtime update that happened somewhat recently.

**Metadata**

```
[glados@aperture:~]$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/0rbnlnd1pvlpii8p72ybvvg672j2wc2f-bash-interactive-4.4-p23-dev
copying path '/nix/store/0rbnlnd1pvlpii8p72ybvvg672j2wc2f-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.116, NixOS, 19.09.2477.a7ceb2536ab (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(glados): `""`
 - channels(root): `"nixos-20.03.1619.ab3adfe1c76"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86749
