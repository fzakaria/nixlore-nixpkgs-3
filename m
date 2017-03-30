From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve error message for (faulty) list in `buildInputs`
Date: Thu, 30 Mar 2017 11:44:47 +0000
Message-ID: <24462.c290386561@nixpkgs.nixlore.dev>
In-Reply-To: <24462@nixpkgs.nixlore.dev>
References: <24462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24462#issuecomment-290386561
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see how seeing
```applewmproto fontjismisc libXdmcp mkfontscale xcursorgen xf86videointel xineramaproto appres fontmicromisc libXext pixman xcursorthemes xf86videomach64 xinit bdftopcf fontmisccyrillic libXfixes presentproto xdm xf86videomga xinput bigreqsproto fontmiscethiopic libXfont printproto xdpyinfo xf86videoneomagic xkbcomp compositeproto fontmiscmeltho libXfont2 randrproto xdriinfo xf86videonewport xkbevd damageproto fontmiscmisc libXft recordproto xev xf86videonouveau xkbprint dmxproto fontmuttmisc libXi recurseForDerivations xextproto xf86videonv xkbutils dri2proto fontschumachermisc libXinerama renderproto xeyes xf86videoopenchrome xkeyboardconfig dri3proto fontscreencyrillic libXmu resourceproto xf86bigfontproto xf86videoqxl xkill encodings fontsonymisc libXp scrnsaverproto xf86dgaproto xf86videor128 xlibsWrapper fixesproto fontsproto libXpm sessreg xf86driproto xf86videorendition xlsatoms fontadobe100dpi fontsunmisc libXpresent setxkbmap xf86inputevdev xf86videos3virge xlsclients fontadobe75dpi fontutil libXrandr smproxy xf86inputjoystick xf86videosavage xlsfonts fontadobeutopia100dpi fontwinitzkicyrillic libXrender twm xf86inputkeyboard xf86videosiliconmotion xmag fontadobeutopia75dpi fontxfree86type1 libXres utilmacros xf86inputlibinput xf86videosis xmessage fontadobeutopiatype1 gccmakedep libXt videoproto xf86inputmouse xf86videosisusb xmodmap fontalias glproto libXtst windowswmproto xf86inputsynaptics xf86videosuncg6 xorgcffiles fontarabicmisc iceauth libXv x11perf xf86inputvmmouse xf86videosunffb xorgdocs fontbh100dpi imake libXvMC xauth xf86inputvoid xf86videosunleo xorgserver fontbh75dpi inputproto libXxf86dga xbacklight xf86miscproto xf86videotdfx xorgsgmldoctools fontbhlucidatypewriter100dpi kbproto libXxf86misc xbitmaps xf86videoamdgpu xf86videotga xpr fontbhlucidatypewriter75dpi libAppleWM libXxf86vm xcbproto xf86videoark xf86videotrident xprop fontbhttf libFS libdmx xcbutil xf86videoast xf86videov4l xproto fontbhtype1 libICE libfontenc xcbutilcursor xf86videoati xf86videovesa xrandr fontbitstream100dpi libSM libpciaccess xcbutilerrors xf86videochips xf86videovmware xrdb fontbitstream75dpi libWindowsWM libpthreadstubs xcbutilimage xf86videocirrus xf86videovoodoo xrefresh fontbitstreamtype1 libX11 libxcb xcbutilkeysyms xf86videodummy xf86videowsfb xset fontcronyxcyrillic libXScrnSaver libxkbfile xcbutilrenderutil xf86videofbdev xf86videoxgi xsetroot fontcursormisc libXau libxshmfence xcbutilwm xf86videogeode xf86vidmodeproto xtrans fontdaewoomisc libXaw lndir xclock xf86videoglide xfs xvinfo fontdecmisc libXcomposite luit xcmiscproto xf86videoglint xgamma xwd fontibmtype1 libXcursor makedepend xcmsdb xf86videoi128 xgc xwininfo fontisasmisc libXdamage mkfontdir xcompmgr xf86videoi740 xhost xwud```

would help significantly, and I don't think introspecting incorrect values that may be huge (consider accidentally passing the entirety of pkgs rather than just xorg) is the responsibility of the error message.
