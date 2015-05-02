From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager and dnsmasq binary
Date: Sat, 02 May 2015 09:44:03 +0000
Message-ID: <7593.c98341538@nixpkgs.nixlore.dev>
In-Reply-To: <7593@nixpkgs.nixlore.dev>
References: <7593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7593#issuecomment-98341538
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you look at your /nix/var/nix/log folder there are the build logs for
everything. See if you can find the one you built and search for dnsmasq to
see if it's actually trying to configure it.

Could be a bug in NM...

On Sat, May 2, 2015, 11:38 AM Stroe Dan Ștefan notifications@github.com
wrote:

> More tests with new version 0.9.8.10 and configuration:
> 
> (pkgs.lib.overrideDerivation pkgs.networkmanager (attrs: {
> configureFlags = [
> "--with-distro=exherbo"
> "--with-dhclient=${dhcp}/sbin/dhclient"
> 
> # Upstream prefers dhclient, so don't add dhcpcd to the closure
> 
> #"--with-dhcpcd=${dhcpcd}/sbin/dhcpcd"
> "--with-dhcpcd=no"
> "--with-iptables=${iptables}/sbin/iptables"
> "--with-udev-dir=\${out}/lib/udev"
> "--with-resolvconf=${openresolv}/sbin/resolvconf"
> "--sysconfdir=/etc" "--localstatedir=/var"
> "--with-dbus-sys-dir=\${out}/etc/dbus-1/system.d"
> "--with-crypto=gnutls" "--disable-more-warnings"
> "--with-systemdsystemunitdir=$(out)/etc/systemd/system"
> "--with-kernel-firmware-dir=/run/current-system/firmware"
> "--with-session-tracking=systemd"
> "--with-modem-manager-1"
> "--with-dnsmasq=/run/current-system/sw/bin/dnsmasq"
> ];
> }))
> 
> with same result:
> 
> 1351 open("/var/run/nm-dnsmasq-enp0s10.pid", O_RDONLY|O_LARGEFILE) = -1
> ENOENT (No such file or directory)
> 1351 access("/usr/local/sbin/dnsmasq", F_OK) = -1 ENOENT (No such file or
> directory)
> 1351 access("/usr/sbin/dnsmasq", F_OK) = -1 ENOENT (No such file or
> directory)
> 1351 access("/sbin/dnsmasq", F_OK) = -1 ENOENT (No such file or directory)
> 
> I need to do a debug build with a sepparate environment for test only. I
> am trying to read about how will I exactly do that.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/7593#issuecomment-98341390.
