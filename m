From: "bchallenor" <bchallenor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd resolved's resolvconf compatibility is broken
Date: Fri, 31 Jan 2020 12:59:19 +0000
Message-ID: <54617.c580723629@nixpkgs.nixlore.dev>
In-Reply-To: <54617@nixpkgs.nixlore.dev>
References: <54617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54617#issuecomment-580723629
X-GitHub-Login: bchallenor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is fixed with systemd 243, thanks:
```
$ resolvconf --version
systemd 243 (243)
+PAM +AUDIT -SELINUX +IMA +APPARMOR +SMACK -SYSVINIT +UTMP -LIBCRYPTSETUP +GCRYPT -GNUTLS +ACL +XZ +LZ4 +SECCOMP +BLKID -ELFUTILS +KMOD +IDN2 -IDN +PCRE2 default-hierarchy=hybrid

$ grep nameserver /run/systemd/resolve/resolv.conf
nameserver 1.1.1.1

$ echo nameserver 8.8.8.8 | sudo resolvconf -a wlan0 

$ grep nameserver /run/systemd/resolve/resolv.conf
nameserver 8.8.8.8

$ sudo resolvconf -d wlan0 

$ grep nameserver /run/systemd/resolve/resolv.conf
nameserver 1.1.1.1
```
