From: "2chilled" <2chilled@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Teamviewer package is broken
Date: Wed, 13 Jan 2016 14:35:27 +0000
Message-ID: <12362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12362
X-GitHub-Login: 2chilled
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-version 15.09.911.53286a8 (Dingo)`
# How to reproduce
1. Set the following in nixpkgs.config:
   `
   teamviewer10.sha256 = "10risay1a5a85ijbjaz2vxqbfxygpxslvh0dvzz32k988hr9p1gk";
   teamviewer10.url = "http://download.teamviewer.com/download/version_10x/teamviewer_amd64.deb";
   `
2. Set `services.teamviewer.enable = true;`
3. Run `nixos-rebuild switch`
4. Run `teamviewer`
5. Observe something like 
   `
   '/nix/store/5mjhg48hih71cp7grddjc9hkv7jf6s1k-teamviewer-10.0.37742/share/teamviewer/tv_bin/script/tvw_exec: 
              Zeile 33: 
              /nix/store/5mjhg48hih71cp7grddjc9hkv7jf6s1k-teamviewer-10.0.37742/share/teamviewer/tv_bin/wine/bin/wineserver: 
              No such file or directory'
   `
# Expected

Full functional teamviewer UI

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12362
