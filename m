From: "apatil" <apatil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pptp package contains pptpsetup, which references pptpd, but not pptpd
Date: Wed, 09 Dec 2015 01:14:46 +0000
Message-ID: <11563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11563
X-GitHub-Login: apatil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pptp package generates a shell script called pptpsetup, which references an executable called pppd.

``` shell
anand@anand-mbp> grep which /home/anand/.nix-profile/sbin/pptpsetup                               
    my $command = q/strings `which pppd`|grep -i mppe|wc --lines/;
```

pppd is present in the Nix store, but is not symlinked into the environment:

``` shell
anand@anand-mbp> sudo find / -name pppd                                  ~
/nix/store/4sfdrfz0ldcrf6kd027jslpbjy93sq5j-ppp-2.4.7/include/pppd
/nix/store/4sfdrfz0ldcrf6kd027jslpbjy93sq5j-ppp-2.4.7/bin/pppd
/nix/store/4sfdrfz0ldcrf6kd027jslpbjy93sq5j-ppp-2.4.7/lib/pppd
[1] anand@anand-mbp> which pppd                                              ~
pppd not found
```

Consequently, there's an error when I try to run pptpsetup:

``` shell
sh: which: command not found
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11563
