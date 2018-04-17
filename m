From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: network-manager-applet does not prompt for wifi passphrase when selecting a new network
Date: Tue, 17 Apr 2018 21:40:12 +0000
Message-ID: <38967.c382156973@nixpkgs.nixlore.dev>
In-Reply-To: <38967@nixpkgs.nixlore.dev>
References: <38967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38967#issuecomment-382156973
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Other than that, if upstream is unable to reproduce it, we could try to find the offending codepath ourselves.

Very nice effort on the debugging. I learned a few tricks reading that comment, so thanks.

> A note in release notes is friendly enough for me.

I must say I wholeheartedly disagree. I understand that NixOS targets power-users but finding yourself with a host that you can't get on the network after install/upgrade without any obvious error messages is one of the most frustrating experience we could give to our users.

I've confirmed that the following fixes the issue:
```diff
--- a/pkgs/tools/networking/network-manager-applet/default.nix
+++ b/pkgs/tools/networking/network-manager-applet/default.nix
@@ -32,7 +32,7 @@ in stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ meson ninja intltool pkgconfig wrapGAppsHook gobjectIntrospection gtk-doc docbook_xsl libxml2 ];
 
-  propagatedUserEnvPkgs = [ hicolor-icon-theme ];
+  propagatedUserEnvPkgs = [ hicolor-icon-theme gnome3.gnome-keyring ];
 
   NIX_CFLAGS = [
     ''-DMOBILE_BROADBAND_PROVIDER_INFO=\"${mobile-broadband-provider-info}/share/mobile-broadband-provider-info/serviceproviders.xml\"''
```
Also, the additional closure is quite small:
```
$ nix-store -qR $(nix-build --no-out-link -E '(with import <nixpkgs> {}; gnome3.gnome-keyring)') | sort -u > keyring
$ nix-store -qR $(nix-build --no-out-link -E '(with import <nixpkgs> {}; networkmanagerapplet)') | sort -u > nm-applet
$ diff keyring nm-applet | grep ^\< | cut -f 2 -d \  | xargs du -csm | sort -rn
28	total
11	/nix/store/hk521cvcfcr4h86294xpsrq417141rkz-gnupg-2.2.5
6	/nix/store/yjad1cam4bxfncdp0sb4192flyaaalrz-openssh-7.6p1
6	/nix/store/qn7mp31l6c4dx69k5296lsf2gixg5i9n-gnome-keyring-3.28.0.2
4	/nix/store/bfl18g64b6pgyjr9l2nkskkfkg9g2hgd-gcr-3.28.0
2	/nix/store/p4kn6rx7akmnh5vps2pg9ag1i8419cgb-libgnome-keyring-3.12.0
1	/nix/store/xhx7fr3x4jzkv8s726ddncvfdrd93j40-pcsclite-1.8.23
1	/nix/store/rl35hp1q42ngxgdhv8awd681z6x7j7wk-libedit-20160903-3.1
1	/nix/store/pjw5r8xfxsf90qa6jl8zxcm837hvif7r-npth-1.5
1	/nix/store/f2l76817cjfm20894h4wzipbkaq4kqvb-libassuan-2.5.1
1	/nix/store/9b8aqmbivy7i0b5mzsf08wd2rws2p59i-libksba-1.3.5
```
I'd argue that unless we can find a better solution, adding this dependency is better than keeping the silent failure. Upstream has been unresponsive for years but if they ever wake up it's easy enough for us to revert the workaround.

Other than Gnome Keyring, what other backends to libsecrets are there? I could only find KWallet and greping into nixpkgs suggests that KDE doesn't even use `networkmanagerapplet`, at least unless a user explicitly installs it.
