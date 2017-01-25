From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell with `jre` pulls `jdk`
Date: Wed, 25 Jan 2017 18:16:41 +0000
Message-ID: <22140.c275188087@nixpkgs.nixlore.dev>
In-Reply-To: <22140@nixpkgs.nixlore.dev>
References: <22140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22140#issuecomment-275188087
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still confused though, because:

```
$ nix-shell -p jre
these paths will be fetched (101.72 MiB download, 326.19 MiB unpacked):
  /nix/store/2d5cnh15pfmycb8wdkvdalliax02n5x1-bash-4.4-p5-dev
  /nix/store/2lpdnklri66xgc387m72pc5iwmnlmzwi-gconf-2.32.4
  /nix/store/2rqn880cvkkxk81njarr85r9l25sd7y1-jasper-2.0.6
  /nix/store/3fdknn25zd5axb6lv6jxlfxaahh9iwid-avahi-0.6.32
  /nix/store/5ys94fasi5r2db8dvcdcqzr8nzl055qk-bash-4.4-p5-info
  /nix/store/6cc87jg0ilykv6p086jm4spbsf4b19gs-gtk+-2.24.31
  /nix/store/7ajp4apc632f388bkkvs4r29c7m52ng3-cups-2.1.4
  /nix/store/94pjf4vqv39ynnwqsvh9qcap2rifd62k-openjdk-8u122b04
  /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools
  /nix/store/db079ghmz4ih55xzz8rsbh6b3547s3q0-gdk-pixbuf-2.36.3
  /nix/store/lan2w3ab1mvpxj3ppiw2sizh8i7rpz7s-busybox
  /nix/store/p7rs9b1zhfv4hc527vj91jdy8d7zqs9b-dbus-glib-0.108
  /nix/store/w4vh9k4p6n8r197ka2ixiqndqmr9b0pa-openjdk-8u122b04-jre
  /nix/store/x4jqcwr4kwhi504rba3asmqck1wzy832-polkit-0.113
  /nix/store/yn0dd061xs8sfw484k88240inv9x0wb8-bash-4.4-p5-doc
  /nix/store/z3sb5cxw3mxf625lg085acdv59g90fga-gnome-vfs-2.24.4
```

Note the `openjdk` in there, as well as `openjdk-jre`. However, if I `nix-store -q --tree /nix/store/w4vh9k4p6n8r197ka2ixiqndqmr9b0pa-openjdk-8u122b04-jre`, I don't see the plain `openjdk` dependency in there. Anyone know why it's getting fetched?
