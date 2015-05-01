From: "ssgen" <ssgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager and dnsmasq binary
Date: Fri, 01 May 2015 06:32:38 +0000
Message-ID: <7593.c98058129@nixpkgs.nixlore.dev>
In-Reply-To: <7593@nixpkgs.nixlore.dev>
References: <7593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7593#issuecomment-98058129
X-GitHub-Login: ssgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Theese were the results ...
I was allready with a config like:

(pkgs.lib.overrideDerivation pkgs.networkmanager (attrs: {
        configureFlags = [
            "--with-distro=exherbo"
            "--with-dhclient=${dhcp}/sbin/dhclient"
            # Upstream prefers dhclient, so don't add dhcpcd to the closure
            #"--with-dhcpcd=${dhcpcd}/sbin/dhcpcd"
            "--with-dhcpcd=no"
            "--with-iptables=${iptables}/sbin/iptables"
            "--with-udev-dir=\${out}/lib/udev"
            "--with-resolvconf=${openresolv}/sbin/resolvconf"
            "--sysconfdir=/etc" "--localstatedir=/var"
            "--with-dbus-sys-dir=\${out}/etc/dbus-1/system.d"
            "--with-crypto=gnutls" "--disable-more-warnings"
            "--with-systemdsystemunitdir=$(out)/etc/systemd/system"
            "--with-kernel-firmware-dir=/run/current-system/firmware"
            "--with-session-tracking=systemd"
            "--with-modem-manager-1"
            "--with-dnsmasq=/run/current-system/sw/bin/dnsmasq"
        ];
    }))

I should try something like individually building the networkmanager package. I should read more about it atm ...

Regards
