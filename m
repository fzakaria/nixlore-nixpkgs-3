From: "nickbeljaev" <nickbeljaev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] solvespace2x: init at 2.x
Date: Sat, 16 Dec 2017 23:22:36 +0000
Message-ID: <32651.c352218885@nixpkgs.nixlore.dev>
In-Reply-To: <32651@nixpkgs.nixlore.dev>
References: <32651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32651#issuecomment-352218885
X-GitHub-Login: nickbeljaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej 
[nick@astra16:~]$ nix-env -iA nixos.solvespace
replacing old ‘solvespace-2.x’
installing ‘solvespace-2.3-20170808’

[nick@astra16:~]$ solvespace

** (solvespace:14120): WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
SolveSpace!


(solvespace:14120): Gtk-WARNING **: Could not find the icon 'pan-end-symbolic'. The 'hicolor' theme
was not found either, perhaps you need to install it.
You can get a copy from:
        http://icon-theme.freedesktop.org/releases

(solvespace:14120): GLib-GIO-ERROR **: No GSettings schemas are installed on the system
Trace/breakpoint trap

------------my comment----------------------
""Fatal error when touch menu open or save, probably gtk3 widgets cause.""

[nick@astra16:~]$ cd pr/nix/nixpkgs

[nick@astra16:~/pr/nix/nixpkgs]$ nix-build -A solvespace
/nix/store/cb7zw35mcsm6pb5sn49kax4nylx1lsjb-solvespace-2.3-20170808

[nick@astra16:~/pr/nix/nixpkgs]$ nix-env -f . -iA solvespace
replacing old ‘solvespace-2.3-20170808’
installing ‘solvespace-2.3-20170808’

[nick@astra16:~/pr/nix/nixpkgs]$ solvespace
Illegal instruction

@orivej 
If You have some time, pls tray this variant in your VM
[solvespace_openbox.nix.txt](https://github.com/NixOS/nixpkgs/files/1565271/solvespace_openbox.nix.txt)

PS When I dug up this problem see threds approwed that solvespace on gtk3 is crude today and
branch solvespace/2.x on gtk2 was maked for practical used this program, which I needed.

https://github.com/solvespace/solvespace/tree/2.x
last string in Linux build section:
"A fully functional port to GTK3 is available, but not recommended for use due to bugs in this toolkit."
