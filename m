From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X server not listening even with xserver.enableTCP
Date: Mon, 24 Apr 2017 17:50:07 +0000
Message-ID: <25125.c296767953@nixpkgs.nixlore.dev>
In-Reply-To: <25125@nixpkgs.nixlore.dev>
References: <25125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25125#issuecomment-296767953
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I was able to get this working on 17.03 by adding:

```
services.xserver.displayManager.lightdm.extraSeatDefaults = ''
xserver-allow-tcp=true
'';
services.xserver.displayManager.xserverArgs = [ "-listen tcp" ];
```

```
~  ps uax | grep bin/X
root      9779  2.3  0.3 441276 64512 tty7     Ssl+ 18:42   0:04 /nix/store/bf2rschjnypqvq0lx2xfxhcyjvmkhhjh-xorg-server-1.19.2/bin/X -terminate -config /nix/store/b11pxm9z613zx0zq2v138is8ak8ymxzp-xserver.conf -xkbdir /nix/store/syrngcziqwii2qhvs4nfgv28xxmr5c96-xkeyboard-config-2.20/etc/X11/xkb -verbose 3 -logfile /dev/null -dpi 192 -listen tcp -logfile /var/log/X.0.log :0 -seat seat0 -auth /run/root/:0 vt7 -novtswitch
~  sudo netstat -tlpn| grep X
tcp        0      0 0.0.0.0:6000            0.0.0.0:*               LISTEN      9779/X
tcp6       0      0 :::6000                 :::*                    LISTEN      9779/X
```

which seems a bit convoluted but would appear to be working for me. Haven't tested this on unstable but you could give it a try. HTH.
