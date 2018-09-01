From: "tgharib" <tgharib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: debootstrap seems to be broken (cannot access chroot binary)
Date: Sat, 01 Sep 2018 19:56:57 +0000
Message-ID: <45915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45915
X-GitHub-Login: tgharib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm running NixOS unstable channel. It seems no matter what I do, I can't get it working. Here is my attempt:

    [/var/lib]$ sudo mkdir machines
    [sudo] password for owner: 
    
    [/var/lib]$ cd machines/
    
    [/var/lib/machines]$ sudo mkdir myDebian
    
    [/var/lib/machines]$ debootstrap testing myDebian
    E: debootstrap can only run as root
    
    [/var/lib/machines]$ sudo !!
    sudo debootstrap testing myDebian
    I: Keyring file not available at /usr/share/keyrings/debian-archive-keyring.gpg; switching to https mirror https://deb.debian.org/debian
    I: Retrieving InRelease 
    I: Retrieving Packages 
    I: Validating Packages 
    I: Resolving dependencies of required packages...
    I: Resolving dependencies of base packages...
    I: Checking component main on https://deb.debian.org/debian...
    I: Retrieving libacl1 2.2.52-3+b1
    I: Validating libacl1 2.2.52-3+b1
    I: Retrieving adduser 3.117
    I: Validating adduser 3.117
    I: Retrieving libapparmor1 2.13-8
    I: Validating libapparmor1 2.13-8
    I: Retrieving apt 1.6.4
    I: Validating apt 1.6.4
    I: Retrieving apt-transport-https 1.6.4
    I: Validating apt-transport-https 1.6.4
    I: Retrieving apt-utils 1.6.4
    I: Validating apt-utils 1.6.4
    I: Retrieving libapt-inst2.0 1.6.4
    I: Validating libapt-inst2.0 1.6.4
    I: Retrieving libapt-pkg5.0 1.6.4
    I: Validating libapt-pkg5.0 1.6.4
    I: Retrieving libargon2-1 0~20171227-0.1
    I: Validating libargon2-1 0~20171227-0.1
    I: Retrieving libattr1 1:2.4.47-2+b2
    I: Validating libattr1 1:2.4.47-2+b2
    I: Retrieving libaudit-common 1:2.8.3-1
    I: Validating libaudit-common 1:2.8.3-1
    I: Retrieving libaudit1 1:2.8.3-1+b1
    I: Validating libaudit1 1:2.8.3-1+b1
    I: Retrieving base-files 10.1
    I: Validating base-files 10.1
    I: Retrieving base-passwd 3.5.45
    I: Validating base-passwd 3.5.45
    I: Retrieving bash 4.4.18-3.1
    I: Validating bash 4.4.18-3.1
    I: Retrieving libdns-export1102 1:9.11.4+dfsg-4
    I: Validating libdns-export1102 1:9.11.4+dfsg-4
    I: Retrieving libisc-export169 1:9.11.4+dfsg-4
    I: Validating libisc-export169 1:9.11.4+dfsg-4
    I: Retrieving bsdmainutils 11.1.2+b1
    I: Validating bsdmainutils 11.1.2+b1
    I: Retrieving libbz2-1.0 1.0.6-9
    I: Validating libbz2-1.0 1.0.6-9
    I: Retrieving ca-certificates 20170717
    I: Validating ca-certificates 20170717
    I: Retrieving libdebconfclient0 0.244
    I: Validating libdebconfclient0 0.244
    I: Retrieving coreutils 8.28-1
    I: Validating coreutils 8.28-1
    I: Retrieving cpio 2.12+dfsg-6
    I: Validating cpio 2.12+dfsg-6
    I: Retrieving cron 3.0pl1-130
    I: Validating cron 3.0pl1-130
    I: Retrieving libcryptsetup12 2:2.0.4-2
    I: Validating libcryptsetup12 2:2.0.4-2
    I: Retrieving dash 0.5.8-2.10
    I: Validating dash 0.5.8-2.10
    I: Retrieving libdb5.3 5.3.28+dfsg1-0.1
    I: Validating libdb5.3 5.3.28+dfsg1-0.1
    I: Retrieving debconf 1.5.69
    I: Validating debconf 1.5.69
    I: Retrieving debconf-i18n 1.5.69
    I: Validating debconf-i18n 1.5.69
    I: Retrieving debian-archive-keyring 2017.7
    I: Validating debian-archive-keyring 2017.7
    I: Retrieving debianutils 4.8.6
    I: Validating debianutils 4.8.6
    I: Retrieving diffutils 1:3.6-1
    I: Validating diffutils 1:3.6-1
    I: Retrieving dmidecode 3.1-2
    I: Validating dmidecode 3.1-2
    I: Retrieving dpkg 1.19.0.5+b1
    I: Validating dpkg 1.19.0.5+b1
    I: Retrieving e2fsprogs 1.44.4-2
    I: Validating e2fsprogs 1.44.4-2
    I: Retrieving libcom-err2 1.44.4-2
    I: Validating libcom-err2 1.44.4-2
    I: Retrieving libext2fs2 1.44.4-2
    I: Validating libext2fs2 1.44.4-2
    I: Retrieving libss2 1.44.4-2
    I: Validating libss2 1.44.4-2
    I: Retrieving libelf1 0.170-0.5
    I: Validating libelf1 0.170-0.5
    I: Retrieving findutils 4.6.0+git+20180808-2
    I: Validating findutils 4.6.0+git+20180808-2
    I: Retrieving gcc-8-base 8.2.0-4
    I: Validating gcc-8-base 8.2.0-4
    I: Retrieving libgcc1 1:8.2.0-4
    I: Validating libgcc1 1:8.2.0-4
    I: Retrieving libstdc++6 8.2.0-4
    I: Validating libstdc++6 8.2.0-4
    I: Retrieving gdbm-l10n 1.14.1-6
    I: Validating gdbm-l10n 1.14.1-6
    I: Retrieving libgdbm5 1.14.1-6+b1
    I: Validating libgdbm5 1.14.1-6+b1
    I: Retrieving libc-bin 2.27-5
    I: Validating libc-bin 2.27-5
    I: Retrieving libc6 2.27-5
    I: Validating libc6 2.27-5
    I: Retrieving libgmp10 2:6.1.2+dfsg-3
    I: Validating libgmp10 2:6.1.2+dfsg-3
    I: Retrieving gpgv 2.2.9-1
    I: Validating gpgv 2.2.9-1
    I: Retrieving libgnutls30 3.5.19-1
    I: Validating libgnutls30 3.5.19-1
    I: Retrieving grep 3.1-2
    I: Validating grep 3.1-2
    I: Retrieving gzip 1.9-2
    I: Validating gzip 1.9-2
    I: Retrieving hostname 3.20
    I: Validating hostname 3.20
    I: Retrieving ifupdown 0.8.32
    I: Validating ifupdown 0.8.32
    I: Retrieving init 1.54
    I: Validating init 1.54
    I: Retrieving init-system-helpers 1.54
    I: Validating init-system-helpers 1.54
    I: Retrieving iproute2 4.17.0-2
    I: Validating iproute2 4.17.0-2
    I: Retrieving iptables 1.6.2-1.1
    I: Validating iptables 1.6.2-1.1
    I: Retrieving libip4tc0 1.6.2-1.1
    I: Validating libip4tc0 1.6.2-1.1
    I: Retrieving libip6tc0 1.6.2-1.1
    I: Validating libip6tc0 1.6.2-1.1
    I: Retrieving libiptc0 1.6.2-1.1
    I: Validating libiptc0 1.6.2-1.1
    I: Retrieving libxtables12 1.6.2-1.1
    I: Validating libxtables12 1.6.2-1.1
    I: Retrieving iputils-ping 3:20180629-2
    I: Validating iputils-ping 3:20180629-2
    I: Retrieving isc-dhcp-client 4.3.5-4+b1
    I: Validating isc-dhcp-client 4.3.5-4+b1
    I: Retrieving isc-dhcp-common 4.3.5-4+b1
    I: Validating isc-dhcp-common 4.3.5-4+b1
    I: Retrieving libjson-c3 0.12.1-1.3
    I: Validating libjson-c3 0.12.1-1.3
    I: Retrieving kmod 25-1
    I: Validating kmod 25-1
    I: Retrieving libkmod2 25-1
    I: Validating libkmod2 25-1
    I: Retrieving less 487-0.1+b1
    I: Validating less 487-0.1+b1
    I: Retrieving libbsd0 0.9.1-1
    I: Validating libbsd0 0.9.1-1
    I: Retrieving libcap-ng0 0.7.9-1
    I: Validating libcap-ng0 0.7.9-1
    I: Retrieving libcap2 1:2.25-1.2
    I: Validating libcap2 1:2.25-1.2
    I: Retrieving libcap2-bin 1:2.25-1.2
    I: Validating libcap2-bin 1:2.25-1.2
    I: Retrieving libestr0 0.1.10-2.1
    I: Validating libestr0 0.1.10-2.1
    I: Retrieving libfastjson4 0.99.8-2
    I: Validating libfastjson4 0.99.8-2
    I: Retrieving libffi6 3.2.1-8
    I: Validating libffi6 3.2.1-8
    I: Retrieving libgcrypt20 1.8.3-1
    I: Validating libgcrypt20 1.8.3-1
    I: Retrieving libgpg-error0 1.32-1
    I: Validating libgpg-error0 1.32-1
    I: Retrieving libidn11 1.33-2.2
    I: Validating libidn11 1.33-2.2
    I: Retrieving libidn2-0 2.0.4-2.2
    I: Validating libidn2-0 2.0.4-2.2
    I: Retrieving liblocale-gettext-perl 1.07-3+b3
    I: Validating liblocale-gettext-perl 1.07-3+b3
    I: Retrieving liblognorm5 2.0.5-1
    I: Validating liblognorm5 2.0.5-1
    I: Retrieving libmnl0 1.0.4-2
    I: Validating libmnl0 1.0.4-2
    I: Retrieving libnetfilter-conntrack3 1.0.7-1
    I: Validating libnetfilter-conntrack3 1.0.7-1
    I: Retrieving libnfnetlink0 1.0.1-3+b1
    I: Validating libnfnetlink0 1.0.1-3+b1
    I: Retrieving libseccomp2 2.3.3-3
    I: Validating libseccomp2 2.3.3-3
    I: Retrieving libselinux1 2.8-1+b1
    I: Validating libselinux1 2.8-1+b1
    I: Retrieving libsemanage-common 2.8-1
    I: Validating libsemanage-common 2.8-1
    I: Retrieving libsemanage1 2.8-1+b1
    I: Validating libsemanage1 2.8-1+b1
    I: Retrieving libsepol1 2.8-1
    I: Validating libsepol1 2.8-1
    I: Retrieving libtasn1-6 4.13-3
    I: Validating libtasn1-6 4.13-3
    I: Retrieving libtext-charwidth-perl 0.04-7.1
    I: Validating libtext-charwidth-perl 0.04-7.1
    I: Retrieving libtext-iconv-perl 1.7-5+b6
    I: Validating libtext-iconv-perl 1.7-5+b6
    I: Retrieving libtext-wrapi18n-perl 0.06-7.1
    I: Validating libtext-wrapi18n-perl 0.06-7.1
    I: Retrieving libunistring2 0.9.10-1
    I: Validating libunistring2 0.9.10-1
    I: Retrieving libzstd1 1.3.5+dfsg-1
    I: Validating libzstd1 1.3.5+dfsg-1
    I: Retrieving logrotate 3.14.0-4
    I: Validating logrotate 3.14.0-4
    I: Retrieving lsb-base 9.20170808
    I: Validating lsb-base 9.20170808
    I: Retrieving dmsetup 2:1.02.145-4.1
    I: Validating dmsetup 2:1.02.145-4.1
    I: Retrieving libdevmapper1.02.1 2:1.02.145-4.1
    I: Validating libdevmapper1.02.1 2:1.02.145-4.1
    I: Retrieving liblz4-1 1.8.2-1
    I: Validating liblz4-1 1.8.2-1
    I: Retrieving mawk 1.3.3-17+b3
    I: Validating mawk 1.3.3-17+b3
    I: Retrieving nano 2.9.8-1
    I: Validating nano 2.9.8-1
    I: Retrieving libncurses6 6.1+20180714-1
    I: Validating libncurses6 6.1+20180714-1
    I: Retrieving libncursesw6 6.1+20180714-1
    I: Validating libncursesw6 6.1+20180714-1
    I: Retrieving libtinfo6 6.1+20180714-1
    I: Validating libtinfo6 6.1+20180714-1
    I: Retrieving ncurses-base 6.1+20180714-1
    I: Validating ncurses-base 6.1+20180714-1
    I: Retrieving ncurses-bin 6.1+20180714-1
    I: Validating ncurses-bin 6.1+20180714-1
    I: Retrieving netbase 5.4
    I: Validating netbase 5.4
    I: Retrieving libhogweed4 3.4-1
    I: Validating libhogweed4 3.4-1
    I: Retrieving libnettle6 3.4-1
    I: Validating libnettle6 3.4-1
    I: Retrieving libnewt0.52 0.52.20-6
    I: Validating libnewt0.52 0.52.20-6
    I: Retrieving whiptail 0.52.20-6
    I: Validating whiptail 0.52.20-6
    I: Retrieving libssl1.1 1.1.0h-4
    I: Validating libssl1.1 1.1.0h-4
    I: Retrieving openssl 1.1.0h-4
    I: Validating openssl 1.1.0h-4
    I: Retrieving libp11-kit0 0.23.13-2
    I: Validating libp11-kit0 0.23.13-2
    I: Retrieving libpam-modules 1.1.8-3.8
    I: Validating libpam-modules 1.1.8-3.8
    I: Retrieving libpam-modules-bin 1.1.8-3.8
    I: Validating libpam-modules-bin 1.1.8-3.8
    I: Retrieving libpam-runtime 1.1.8-3.8
    I: Validating libpam-runtime 1.1.8-3.8
    I: Retrieving libpam0g 1.1.8-3.8
    I: Validating libpam0g 1.1.8-3.8
    I: Retrieving libpcre3 2:8.39-11
    I: Validating libpcre3 2:8.39-11
    I: Retrieving perl-base 5.26.2-7
    I: Validating perl-base 5.26.2-7
    I: Retrieving libpopt0 1.16-11
    I: Validating libpopt0 1.16-11
    I: Retrieving libprocps7 2:3.3.15-2
    I: Validating libprocps7 2:3.3.15-2
    I: Retrieving procps 2:3.3.15-2
    I: Validating procps 2:3.3.15-2
    I: Retrieving readline-common 7.0-5
    I: Validating readline-common 7.0-5
    I: Retrieving rsyslog 8.37.0-2
    I: Validating rsyslog 8.37.0-2
    I: Retrieving sed 4.5-1
    I: Validating sed 4.5-1
    I: Retrieving sensible-utils 0.0.12
    I: Validating sensible-utils 0.0.12
    I: Retrieving login 1:4.5-1.1
    I: Validating login 1:4.5-1.1
    I: Retrieving passwd 1:4.5-1.1
    I: Validating passwd 1:4.5-1.1
    I: Retrieving libslang2 2.3.2-1+b1
    I: Validating libslang2 2.3.2-1+b1
    I: Retrieving libsystemd0 239-7
    I: Validating libsystemd0 239-7
    I: Retrieving libudev1 239-7
    I: Validating libudev1 239-7
    I: Retrieving systemd 239-7
    I: Validating systemd 239-7
    I: Retrieving systemd-sysv 239-7
    I: Validating systemd-sysv 239-7
    I: Retrieving udev 239-7
    I: Validating udev 239-7
    I: Retrieving sysvinit-utils 2.88dsf-59.10
    I: Validating sysvinit-utils 2.88dsf-59.10
    I: Retrieving tar 1.30+dfsg-2
    I: Validating tar 1.30+dfsg-2
    I: Retrieving tasksel 3.45
    I: Validating tasksel 3.45
    I: Retrieving tasksel-data 3.45
    I: Validating tasksel-data 3.45
    I: Retrieving tzdata 2018e-1
    I: Validating tzdata 2018e-1
    I: Retrieving bsdutils 1:2.32.1-0.1
    I: Validating bsdutils 1:2.32.1-0.1
    I: Retrieving fdisk 2.32.1-0.1
    I: Validating fdisk 2.32.1-0.1
    I: Retrieving libblkid1 2.32.1-0.1
    I: Validating libblkid1 2.32.1-0.1
    I: Retrieving libfdisk1 2.32.1-0.1
    I: Validating libfdisk1 2.32.1-0.1
    I: Retrieving libmount1 2.32.1-0.1
    I: Validating libmount1 2.32.1-0.1
    I: Retrieving libsmartcols1 2.32.1-0.1
    I: Validating libsmartcols1 2.32.1-0.1
    I: Retrieving libuuid1 2.32.1-0.1
    I: Validating libuuid1 2.32.1-0.1
    I: Retrieving mount 2.32.1-0.1
    I: Validating mount 2.32.1-0.1
    I: Retrieving util-linux 2.32.1-0.1
    I: Validating util-linux 2.32.1-0.1
    I: Retrieving vim-common 2:8.1.0320-1
    I: Validating vim-common 2:8.1.0320-1
    I: Retrieving vim-tiny 2:8.1.0320-1
    I: Validating vim-tiny 2:8.1.0320-1
    I: Retrieving xxd 2:8.1.0320-1
    I: Validating xxd 2:8.1.0320-1
    I: Retrieving liblzma5 5.2.2-1.3
    I: Validating liblzma5 5.2.2-1.3
    I: Retrieving zlib1g 1:1.2.11.dfsg-1
    I: Validating zlib1g 1:1.2.11.dfsg-1
    I: Chosen extractor for .deb packages: dpkg-deb
    I: Extracting libacl1...
    I: Extracting adduser...
    I: Extracting apt...
    I: Extracting libapt-pkg5.0...
    I: Extracting libattr1...
    I: Extracting libaudit-common...
    I: Extracting libaudit1...
    I: Extracting base-files...
    I: Extracting base-passwd...
    I: Extracting bash...
    I: Extracting libbz2-1.0...
    I: Extracting libdebconfclient0...
    I: Extracting coreutils...
    I: Extracting dash...
    I: Extracting libdb5.3...
    I: Extracting debconf...
    I: Extracting debian-archive-keyring...
    I: Extracting debianutils...
    I: Extracting diffutils...
    I: Extracting dpkg...
    I: Extracting e2fsprogs...
    I: Extracting libcom-err2...
    I: Extracting libext2fs2...
    I: Extracting libss2...
    I: Extracting findutils...
    I: Extracting gcc-8-base...
    I: Extracting libgcc1...
    I: Extracting libstdc++6...
    I: Extracting libc-bin...
    I: Extracting libc6...
    I: Extracting libgmp10...
    I: Extracting gpgv...
    I: Extracting libgnutls30...
    I: Extracting grep...
    I: Extracting gzip...
    I: Extracting hostname...
    I: Extracting init-system-helpers...
    I: Extracting libcap-ng0...
    I: Extracting libffi6...
    I: Extracting libgcrypt20...
    I: Extracting libgpg-error0...
    I: Extracting libidn2-0...
    I: Extracting libseccomp2...
    I: Extracting libselinux1...
    I: Extracting libsemanage-common...
    I: Extracting libsemanage1...
    I: Extracting libsepol1...
    I: Extracting libtasn1-6...
    I: Extracting libunistring2...
    I: Extracting libzstd1...
    I: Extracting liblz4-1...
    I: Extracting mawk...
    I: Extracting libncursesw6...
    I: Extracting libtinfo6...
    I: Extracting ncurses-base...
    I: Extracting ncurses-bin...
    I: Extracting libhogweed4...
    I: Extracting libnettle6...
    I: Extracting libp11-kit0...
    I: Extracting libpam-modules...
    I: Extracting libpam-modules-bin...
    I: Extracting libpam-runtime...
    I: Extracting libpam0g...
    I: Extracting libpcre3...
    I: Extracting perl-base...
    I: Extracting sed...
    I: Extracting login...
    I: Extracting passwd...
    I: Extracting libsystemd0...
    I: Extracting libudev1...
    I: Extracting sysvinit-utils...
    I: Extracting tar...
    I: Extracting tzdata...
    I: Extracting bsdutils...
    I: Extracting fdisk...
    I: Extracting libblkid1...
    I: Extracting libfdisk1...
    I: Extracting libmount1...
    I: Extracting libsmartcols1...
    I: Extracting libuuid1...
    I: Extracting mount...
    I: Extracting util-linux...
    I: Extracting liblzma5...
    I: Extracting zlib1g...
    W: Failure trying to run: chroot "/var/lib/machines/myDebian" /bin/true
    W: See /var/lib/machines/myDebian/debootstrap/debootstrap.log for details

Here is the log:

    2018-09-01 14:33:38 URL:https://cdn-aws.deb.debian.org/debian/dists/testing/InRelease [149528/149528] -> "/var/lib/machines/myDebian/var/lib/apt/lists/partial/deb.debian.org_debian_dists_testing_InRelease" [1]
    2018-09-01 14:33:42 URL:https://cdn-aws.deb.debian.org/debian/dists/testing/main/binary-amd64/by-hash/SHA256/27f899a006f8bb7c552b3f4da75f9c9b93174e8babade4345a1dc41fc0e12e68 [7593972/7593972] -> "/var/lib/machines/myDebian/var/lib/apt/lists/partial/deb.debian.org_debian_dists_testing_main_binary-amd64_Packages.xz" [1]
    2018-09-01 14:34:01 URL:https://cdn-aws.deb.debian.org/debian/pool/main/a/acl/libacl1_2.2.52-3+b1_amd64.deb [28110/28110] -> "/var/lib/machines/myDebian//var/cache/apt/archives/partial/libacl1_2.2.52-3+b1_amd64.deb" [1]
    2018-09-01 14:34:02 URL:https://cdn-aws.deb.debian.org/debian/pool/main/a/adduser/adduser_3.117_all.deb [240100/240100] -> "/var/lib/machines/myDebian//var/cache/apt/archives/partial/adduser_3.117_all.deb" [1]
    2018-09-01 14:34:02 URL:https://cdn-aws.deb.debian.org/debian/pool/main/a/apparmor/libapparmor1_2.13-8_amd64.deb [91280/91280] -> "/var/lib/machines/myDebian//var/cache/apt/archives/partial/libapparmor1_2.13-8_amd64.deb" [1]
    2018-09-01 14:34:03 URL:https://cdn-aws.deb.debian.org/debian/pool/main/a/apt/apt_1.6.4_amd64.deb [1312336/1312336] -> "/var/lib/machines/myDebian//var/cache/apt/archives/partial/apt_1.6.4_amd64.deb" [1]
    2018-09-01 14:34:03 URL:https://cdn-aws.deb.debian.org/debian/pool/main/a/apt/apt-transport-https_1.6.4_all.deb [145044/145044] -> "/var/lib/machines/myDebian//var/cache/apt/archives/partial/apt-transport-https_1.6.4_all.deb" [1]
    2018-09-01 14:34:04 URL:https://cdn-aws.deb.debian.org/debian/pool/main/a/apt/apt-utils_1.6.4_amd64.deb [418788/418788] -> "/var/lib/machines/myDebian//var/cache/apt/archives/partial/apt-utils_1.6.4_amd64.deb" [1]
    2018-09-01 14:34:04 URL:https://cdn-aws.deb.debian.org/debian/pool/main/a/apt/libapt-inst2.0_1.6.4_amd64.deb [200484/200484] -> "/var/lib/machines/myDebian//var/cache/apt/archives/partial/libapt-inst2.0_1.6.4_amd64.deb" [1]
    2018-09-01 14:34:04 URL:https://cdn-aws.deb.debian.org/debian/pool/main/a/apt/libapt-pkg5.0_1.6.4_amd64.deb [950700/950700] -> "/var/lib/machines/myDebian//var/cache/apt/archives/partial/libapt-pkg5.0_1.6.4_amd64.deb" [1]
    [etc...]
    2018-09-01 14:35:09 URL:https://cdn-aws.deb.debian.org/debian/pool/main/v/vim/vim-common_8.1.0320-1_all.deb [181196/181196] -> "/var/lib/machines/myDebian//var/cache/apt/archives/partial/vim-common_2%3a8.1.0320-1_all.deb" [1]
    2018-09-01 14:35:10 URL:https://cdn-aws.deb.debian.org/debian/pool/main/v/vim/vim-tiny_8.1.0320-1_amd64.deb [594036/594036] -> "/var/lib/machines/myDebian//var/cache/apt/archives/partial/vim-tiny_2%3a8.1.0320-1_amd64.deb" [1]
    2018-09-01 14:35:10 URL:https://cdn-aws.deb.debian.org/debian/pool/main/v/vim/xxd_8.1.0320-1_amd64.deb [138132/138132] -> "/var/lib/machines/myDebian//var/cache/apt/archives/partial/xxd_2%3a8.1.0320-1_amd64.deb" [1]
    2018-09-01 14:35:11 URL:https://cdn-aws.deb.debian.org/debian/pool/main/x/xz-utils/liblzma5_5.2.2-1.3_amd64.deb [233904/233904] -> "/var/lib/machines/myDebian//var/cache/apt/archives/partial/liblzma5_5.2.2-1.3_amd64.deb" [1]
    2018-09-01 14:35:11 URL:https://cdn-aws.deb.debian.org/debian/pool/main/z/zlib/zlib1g_1.2.11.dfsg-1_amd64.deb [94092/94092] -> "/var/lib/machines/myDebian//var/cache/apt/archives/partial/zlib1g_1%3a1.2.11.dfsg-1_amd64.deb" [1]
    /nix/store/nwsjjc1b4riwb0z0m3gkf8h5xw4vyib8-debootstrap-1.0.107/share/debootstrap/functions: line 1045: chroot: command not found
    /nix/store/nwsjjc1b4riwb0z0m3gkf8h5xw4vyib8-debootstrap-1.0.107/share/debootstrap/functions: line 1051: grep: command not found
    /nix/store/nwsjjc1b4riwb0z0m3gkf8h5xw4vyib8-debootstrap-1.0.107/share/debootstrap/functions: line 1051: head: command not found
    /nix/store/nwsjjc1b4riwb0z0m3gkf8h5xw4vyib8-debootstrap-1.0.107/share/debootstrap/functions: line 1051: sed: command not found
    /nix/store/nwsjjc1b4riwb0z0m3gkf8h5xw4vyib8-debootstrap-1.0.107/share/debootstrap/functions: line 1051: cut: command not found

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.63, NixOS, 18.09pre150708.083220867c7 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(owner): `"nixos-18.09pre145524.2a8a5533d18, stable-18.03.132845.5e10df3982d"`
 - channels(root): `"nixos-18.09pre150708.083220867c7, stable-18.03.133017.0e55dde2eaa"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45915
