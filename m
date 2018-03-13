From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma5.systemsettings can't load: kcm_splashscreen, kcm_desktoptheme, kcm_lookandfeel
Date: Tue, 13 Mar 2018 10:24:50 +0000
Message-ID: <27050.c372617391@nixpkgs.nixlore.dev>
In-Reply-To: <27050@nixpkgs.nixlore.dev>
References: <27050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27050#issuecomment-372617391
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also affected by this in very fresh 17.09.
Launching "systemsettings5" in the terminal leads to the very same message.
Configuration.nix pastebin: https://pastebin.com/TPb9QM1C

This is a basic stock desktop system. Installing kdeApplications.kmix, adding user to "audio" group didn't fix this. This leads to all KDE audio applications being unable to output sound or even to start.

@ttuegel  
$ find /run/current-system/sw/lib -name '*phonon4qt5*'  
/run/current-system/sw/lib/libphonon4qt5experimental.so.4.9.1  
/run/current-system/sw/lib/libphonon4qt5.so.4.9.1  
/run/current-system/sw/lib/libphonon4qt5.so.4  
/run/current-system/sw/lib/libphonon4qt5experimental.so  
/run/current-system/sw/lib/libphonon4qt5.so  
/run/current-system/sw/lib/libphonon4qt5experimental.so.4
