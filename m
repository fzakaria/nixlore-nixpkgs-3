From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Found workaround] Steam broken with radeon foss drivers on unstable (16.03pre71289.7ae05ed)
Date: Tue, 10 Nov 2015 22:48:57 +0000
Message-ID: <10950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10950
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Every time I try to launch steam I only get the following message:

```
mkdir: cannot create directory ‘/tmp’: File exists
cp: cannot create regular file ‘/home/philipp/.local/share/Steam/bootstrap.tar.xz’: Permission denied
Running Steam on nixos 16.03pre71289.7ae05ed 64-bit
STEAM_RUNTIME has been set by the user to: /steamrt
Installing breakpad exception handler for appid(steam)/version(0_client)
libGL error: unable to load driver: radeonsi_dri.so
libGL error: driver pointer missing
libGL error: failed to load driver: radeonsi
libGL error: unable to load driver: swrast_dri.so
libGL error: failed to load driver: swrast
```
- nixos-version: 16.03pre71289.7ae05ed
- I already tried to remove ~/.local/share/Steam and it didn't help
- Excerpt of my nix config:
  hardware-configuration.nix
  
  hardware = {
   opengl.driSupport = true;
   pulseaudio.enable = true;
   opengl.driSupport32Bit = true;
   pulseaudio.support32Bit = true;
  };
- [xorg.log](http://pastebin.ca/3246838)
- [glxinfo](http://pastebin.ca/3246840)

Thank you for your help, I will happily provide any more information you might need.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10950
