From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [17.09] squid: fix CVE-2018-1000024 & CVE-2018-1000027
Date: Sun, 04 Feb 2018 09:07:15 +0000
Message-ID: <34582.c362891965@nixpkgs.nixlore.dev>
In-Reply-To: <34582@nixpkgs.nixlore.dev>
References: <34582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34582#issuecomment-362891965
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34582&attempt_id=84cf5437-8fe4-4ed9-9105-304a7d0bf4d2)

Partial log (click to expand)
```
gzipping man pages under /nix/store/y58dw4cnbzi7mwg6nkl9w4r3gbn8p8vb-squid-3.5.27/share/man/
stripping (with flags -S) in /nix/store/y58dw4cnbzi7mwg6nkl9w4r3gbn8p8vb-squid-3.5.27/libexec  /nix/store/y58dw4cnbzi7mwg6nkl9w4r3gbn8p8vb-squid-3.5.27/bin  /nix/store/y58dw4cnbzi7mwg6nkl9w4r3gbn8p8vb-squid-3.5.27/sbin 
patching script interpreter paths in /nix/store/y58dw4cnbzi7mwg6nkl9w4r3gbn8p8vb-squid-3.5.27
/nix/store/y58dw4cnbzi7mwg6nkl9w4r3gbn8p8vb-squid-3.5.27/libexec/basic_smb_auth.sh: interpreter directive changed from "/bin/sh" to "/nix/store/jgw8hxx7wzkyhb2dr9hwsd9h2caaasdc-bash-4.4-p12/bin/sh"
/nix/store/y58dw4cnbzi7mwg6nkl9w4r3gbn8p8vb-squid-3.5.27/libexec/url_fake_rewrite.sh: interpreter directive changed from "/bin/sh" to "/nix/store/jgw8hxx7wzkyhb2dr9hwsd9h2caaasdc-bash-4.4-p12/bin/sh"
/nix/store/y58dw4cnbzi7mwg6nkl9w4r3gbn8p8vb-squid-3.5.27/libexec/cert_valid.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/i6xckn2cfmwry0rnyqpxf14xynghsnls-perl-5.24.3/bin/perl -w"
/nix/store/y58dw4cnbzi7mwg6nkl9w4r3gbn8p8vb-squid-3.5.27/libexec/helper-mux.pl: interpreter directive changed from "/usr/bin/perl" to "/nix/store/i6xckn2cfmwry0rnyqpxf14xynghsnls-perl-5.24.3/bin/perl"
checking for references to /tmp/nix-build-squid-3.5.27.drv-0 in /nix/store/y58dw4cnbzi7mwg6nkl9w4r3gbn8p8vb-squid-3.5.27...
moving /nix/store/y58dw4cnbzi7mwg6nkl9w4r3gbn8p8vb-squid-3.5.27/sbin/* to /nix/store/y58dw4cnbzi7mwg6nkl9w4r3gbn8p8vb-squid-3.5.27/bin
error: build of ‘/nix/store/235bjmqd5q83vlm0jqa7g5wri6x0y6qd-squid-4.0.23.drv’ failed
```
