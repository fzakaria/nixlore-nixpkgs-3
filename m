From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: light is not working withough root
Date: Wed, 17 Oct 2018 16:17:13 +0000
Message-ID: <48623.c430693320@nixpkgs.nixlore.dev>
In-Reply-To: <48623@nixpkgs.nixlore.dev>
References: <48623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48623#issuecomment-430693320
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround I suggest doing (as per https://haikarainen.github.io/light/):

services.udev.extraRules = ''
ACTION=="add", SUBSYSTEM=="backlight", RUN+="${pkgs.coreutils}/bin/chgrp video %S%p/brightness", RUN+="${pkgs.coreutils}/bin/chmod g+w %S%p/brightness"
'';

 services.udev.path = [
  pkgs.coreutils # for chgrp
];

then add your user account to the video group (users.extraUsers.\<name\>.extraGroups) and add light to your systemPackages instead of setting programs.light.enable.
