From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Eclipse configure a default browser
Date: Wed, 18 Jul 2018 08:40:43 +0000
Message-ID: <43724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43724
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When trying out Eclipse MAT (installed via update site) from NixOS eclipse platform, I see the following message when clicking a link.

![image](https://user-images.githubusercontent.com/34454443/42869716-202e7b28-8a76-11e8-9de0-7287d8b6442d.png)

Any browser (pick a random one if you have to) would be better than an error message. I have multiple graphical browsers installed. 

Perhaps we need a `programs.eclipse.default_browser` option which is set by default to `programs.default_browser = "${pkgs.firefox}/bin/firefox";` See https://github.com/NixOS/nixpkgs/issues/43733

### Steps to reproduce

-  Install Eclipse platform 
-  In Eclipse install Eclipse MAT via: http://download.eclipse.org/mat/1.8/update-site/
-  Click on an external link.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.55, NixOS, 18.03.git.411cc55 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43724
