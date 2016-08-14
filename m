From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] Darwin misc. fixes
Date: Sun, 14 Aug 2016 19:21:49 +0000
Message-ID: <17685.c239691438@nixpkgs.nixlore.dev>
In-Reply-To: <17685@nixpkgs.nixlore.dev>
References: <17685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17685#issuecomment-239691438
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin stdenv should be unaffected if that's what you mean by mass rebuild.

From nox, here's what's affected on Darwin:

> bs1770gain gegl libsecret glew110 unrtf geany stm32flash smartmontools gimpPlugins.gap gpshell john tie fontforge-gtk libfreefare stfl boringssl mosquitto dog cwebbin mg gppcscconnectionplugin gpicview newsbeuter-dev cccc sailsd genromfs tm hardlink unclutter gimpPlugins.lqrPlugin runningx libstatgrab gimp nss dclxvi odt2txt openct cddiscid libykneomgr rakudo gimpPlugins.waveletSharpen setroot yubico-piv-tool nspr gimpPlugins.texturize globalplatform dumptorrent newsbeuter sl stricat fox svrcore nssTools erlangR16 gkrellm opensc pcsclite pond

and this is what's affected on Linux:

> gnome3.networkmanager_pptp eclipses.eclipse-sdk-422 gnome3.networkmanager_vpnc awesome jumanji python27Packages.redNotebook hardlink stm32flash gnome3.pomodoro tuxguitar gnome3.gnome-online-miners vimb networkmanager_openvpn networkmanager_openconnect cccc eclipses.eclipse-sdk-431 gnome3.gnome_terminal beets gnome3.networkmanagerapplet stfl gnome3.geary miro dwb gnome3.webkitgtk mg eclipses.eclipse-sdk-421 pond guitarix pytrainer dclxvi eclipses.eclipse-cpp-37 eclipses.eclipse-cpp-36 gnome3.grilo-plugins xiphos genromfs eclipses.eclipse-sdk-451 evince eclipses.eclipse-cpp-44 eclipses.eclipse-sdk-35 newsbeuter gnucash26 font-manager dwb-unwrapped gnome3.networkmanager_openvpn eclipses.eclipse-sdk-442 gnome3.gnome-music mkcast sailsd openmodelica eclipses.eclipse-sdk-36 gnome3.california gnome3.devhelp gnome3.gnome-tweak-tool stricat tie runningx gnome3.vino gnome3.bijiben mu osmo unclutter gnome3.gnome-maps eclipses.eclipse-scala-sdk-40 liferea uzbl eclipses.eclipse-platform-452 eclipses.eclipse-sdk-46 gnome3.networkmanager_openconnect gnome3.gnome-photos gnome3.gnome_online_accounts gnome3.folks gnome3.tracker gnome3.sushi eclipses.eclipse-sdk-452 edit gnome3.libgdata gnome3.gnome-contacts vimprobable2-unwrapped areca networkmanagerapplet gnome3.gnome-calendar unrtf webkitgtk210x eclipses.eclipse-platform-451 webkitgtk2 gnome3.yelp gnome3.gfbgraph gnome3.gnome_shell gnome3.libzapojit surf eclipses.eclipse-platform-45 azureus gnome3.gnome_control_center gnome3.networkmanager_l2tp eclipses.eclipse-cpp-42 darktable gnome3.gnome-user-docs tm vimprobable2 gnome3.seahorse eclipses.eclipse-cpp-43 recoll python27Packages.pywebkitgtk dog networkmanager_l2tp eclipses.eclipse-cpp-45 gnome3.evolution eclipses.eclipse-platform gitg eclipses.eclipse-sdk-45 dumptorrent sl bs1770gain networkmanager_pptp gpicview shotwell gnome3.nautilus evolution_data_server cwebbin odt2txt networkmanager_vpnc gnome3.vinagre gnome3.totem eclipses.eclipse-sdk-37 eclipses.eclipse-sdk-44 gnome3.file-roller epiphany gnome3.gpaste ekiga newsbeuter-dev gnome3.gnome-user-share eclipses.eclipse-modeling-36 midori-unwrapped gnome3.gnome-boxes gnome3.gnome-documents midori boringssl swt vimb-unwrapped libsecret gnome3.webkitgtk24x setroot luakit gnome3.gnome-disk-utility

It might seem weird to have so many affected on Linux but they're good improvement AFAICT. Most are from patching build scripts to use "cc" instead of "gcc". If we ever want to switch Linux from "gcc" to "clang" these changes will make things easier.
