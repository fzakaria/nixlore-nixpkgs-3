From: "rowhit" <rowhit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Curl: (7) Failed to connect to samba.org port 80
Date: Tue, 07 Feb 2017 20:41:05 +0000
Message-ID: <22527.c278133038@nixpkgs.nixlore.dev>
In-Reply-To: <22527@nixpkgs.nixlore.dev>
References: <22527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22527#issuecomment-278133038
X-GitHub-Login: rowhit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix worked. Nix is able to download and compile. However, it complains about number of pem files not matching at the end.
Below is the tail of the build log showing the issue:
/home/royadav/opt/nix/store/2cpgpp7srv20q020swkz90bhnjgf0zvn-openjdk-8u121b13-jre/lib/openjdk/jre/lib/security /tmp/nix-build-openjdk-8u121b13.drv-0/jdk8u-jdk8u121-b13
Number of .pem files produced does not match number of certs read from /home/royadav/opt/nix/store/z1647q87v1mrda1y02vjwd9bg0ypaq8g-nss-cacert-3.28.1/etc/ssl/certs/ca-bundle.crt. at /home/ro
yadav/opt/nix/store/fw0zb873ynjxlmi97yv5fawfx8xvxwjl-generate-cacerts.pl line 346.
170builder for ‘/home/royadav/opt/nix/store/x0l5gz4vpcw04llhllfs5wivj3pzpfmv-openjdk-8u121b13.drv’ failed with exit code 255
error: build of ‘/home/royadav/opt/nix/store/x0l5gz4vpcw04llhllfs5wivj3pzpfmv-openjdk-8u121b13.drv’ failed
