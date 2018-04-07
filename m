From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can NixOS be easier to install into baremetal?
Date: Sat, 07 Apr 2018 16:40:09 +0000
Message-ID: <38499.c379482638@nixpkgs.nixlore.dev>
In-Reply-To: <38499@nixpkgs.nixlore.dev>
References: <38499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38499#issuecomment-379482638
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c I want to contribute more to this issue, if you allow. The same kind of question, that OP asked has been actually going through my own head - _why is it so complicated, why they don't use `var=value;` instead of dedicated nix language_, but then I understood that this would essentially make Windows registry, with exact same issues like migration difficulties and replacing configuration with configuration. Thus hiding the mechanic behind yet another text config would contribute to new problem(s).

Plus, even if I would have a GUI application for something that is _up-front configured_ and _using the configuration language_ for configuration - I would not need to learn nix, which will lead to my inability to handle problems, write proper reports and manage the system to full potential. Do you think Nixos ecosystem would profit from users that can't write the reports, especially at current point?

I strongly think that we instead need to inform the new users about the "pros" and the resulting "cons", so that they expect the reason behind the current design.

This is why I for myself decided to jump right into the cold water, by installing nixos on bare hardware as my main machine and to actually live and document all the deficiencies that I have encountered so that I have motivation to understand and learn from them. This is also how I learned Gentoo in the past. The fastest way to learn is - jump into the cold water with a browser+text editor(+music application?**).

So the only thing I agreed upon was keeping the clean, sorted, "unbracketed" (steamlined) style inside configuration.nix, for example this is an extract:
```
{ config, pkgs, ... }:
let master = import <nixos-master> {}; in

{
imports = [ ./hardware-configuration.nix ];
system.stateVersion = "17.09";
  ##^ systemvar. change only if update process says so.
  ## THIS IS CORE PROFILE. DO NOT TOUCH EVEN AFTER UPDATE, OR ROLLBACK BREAKS.
nix.useSandbox = true;
  ##^ this basically causes complete clean of build environment
nix.buildCores = 0;
  ##^ 0 means "use all available"
nix.maxJobs = 4;
  ##^ matches amount of cpu cores, also used for parallel downloads
nixpkgs.config.allowUnfree = true; 
  ##^ enable to allow firmware and similar closed things in tree.
nixpkgs.config.allowBroken = false; 
  ##^ enable to allow broken packages, this is not recommended.
nixpkgs.config.firefox.enableAdobeFlash = true;
  ##^ must research into "nixpkgs.config" more!
nixpkgs.config.packageOverrides = pkgs: { 
xterm = pkgs.kdeApplications.konsole; 
};
  ##^ xterm entry tries to replace xterm package with konsole package.
nixpkgs.config.pulseaudio = true;
  ##^ enable systemwide pulse integration.

environment.systemPackages = with pkgs; [
##-- -- dependecies
cdrkit
ffmpeg-full
frei0r
libav
libav_12
  ##^ deps of pkg: kdenlive
mpv
  ##^ deps of pkg: smplayer
##-- -- console stuff
bash
bc
binutils
curl
f2fs-tools
file
fuse
gamin
gpm
gitAndTools.gitFull
hdparm
htop
libva-full
libav
libav_12
links2
##-- -- desktop-level services: services for xorg/wayland applications.
desktop_file_utils
glxinfo
gst_all_1.gnonlin
gst_all_1.gst-libav
gst_all_1.gst-plugins-bad
gst_all_1.gst-plugins-base
gst_all_1.gst-plugins-good
gst_all_1.gst-plugins-ugly
gst_all_1.gst-vaapi
gst_all_1.gstreamer
icedtea_web
kdeplasma-addons
##-- -- i18n, documentation and similar stuff
kdeFrameworks.ki18n
##-- -- desktop stuff, pure desktop applications.
ark
audacity
colord-kde
inkscape
firefox
gimp-with-plugins
gsmartcontrol
gwenview
kate
kcalc
kdeApplications.dolphin-plugins
kdeApplications.kdegraphics-thumbnailers
kdeApplications.kdenetwork-filesharing
kdeApplications.kdenlive
kdeApplications.kdf
kdeApplications.kgpg
kdeApplications.kwalletmanager
kdeApplications.okteta
kdeApplications.okular
kdeApplications.print-manager
kdeApplications.spectacle
keepassx-community
konversation
krita
krename
leafpad
libreoffice-fresh
obs-studio
partition-manager
smplayer
smtube
unetbootin
zim
##-- -- games and similar stuff
doomseeker
zandronum
##-- -- testing: testing stuff
transcode
# amarok-kf5
  ##^ broken
];
programs.bash.enableCompletion = true;
programs.gnupg.agent.enable = true;
programs.gnupg.agent.enableSSHSupport = true;

services.acpid.enable = true;
services.kmscon.hwRender = true;
services.locate.enable = true;
services.nixosManual.showManual = true;
## ....
}
```
but its my own preference. I can post full config, if someone is interested, this is from a working desktop baremetal system. Some call it awkward (and use lots of importing/fragmenting + bracketed notation), some like it, both is fine.

I am currently learning how I can make all the proprietary games run on my desktop system.  For this, I again, need to learn nix a bit more, which I am happy to do. And should anything break - I have the config file, my notes and a live usb image for full reinstall within 10 minutes. I have already borked the system once and it was a great experience (the stateVersion var).

** initially the sound setup on my machine was borked, so I could play no music in the background. This is how I got my first report and was helped in managing a public fix.
