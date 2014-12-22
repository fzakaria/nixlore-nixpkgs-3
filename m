From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pavucontrol: use gnome icons (fixes issue #5330).
Date: Mon, 22 Dec 2014 11:37:43 +0000
Message-ID: <5435.c67828119@nixpkgs.nixlore.dev>
In-Reply-To: <5435@nixpkgs.nixlore.dev>
References: <5435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5435#issuecomment-67828119
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... for the record, dependency on gdk-pixbuf confirmed:

```
$ nix-store -q --references `which pavucontrol`
/nix/store/la5imi1602jxhpds9675n2n2d0683lbq-glibc-2.20
/nix/store/r5sxfcwq9324xvcd1z312kb9kkddqvld-bash-4.3-p30
/nix/store/8kwwi48jg6q9c8rg0icdy00mgim9dyfb-glib-2.42.1
/nix/store/fn4l9dssjs0337y6ds0wdqf4i4ag5clg-libX11-1.6.2
/nix/store/x8cpc1r2i1z7r3bihs2jn08kah6c3y37-cairo-1.14.0
/nix/store/0cicviwghmyhymkkafjcz8ili60mgnfm-pango-1.36.8
/nix/store/1c58j1nvqlljvf6cnvl5a5gywmfj6x11-gdk-pixbuf-2.30.8
/nix/store/lg4pnma41vc1vvlb4qsriphk7sq4762r-gcc-4.8.3
/nix/store/28k4g789h84zxc9p4i8cdnlffb18q4i3-libsigc++-2.3.1
/nix/store/39msbqgfkk2q7vj5fn92gfg1nf4g0921-cups-1.7.5
/nix/store/7rh1a5xl16x10yaim8lpwhawi8d5jlrk-glibmm-2.42.0
/nix/store/z3q2n7iqa8858w27zx58nvabnxjphpp9-cairomm-1.11.2
/nix/store/41p7k71p5kd724i9110yddbn7kw05pc6-pangomm-2.34.0
/nix/store/545aqvzhij0wnb9r9swdhpc1h7q57rlq-gnome-icon-theme-3.12.0
/nix/store/dva98adqd3yq2740h0733n4rdmq40rwp-pulseaudio-5.0
/nix/store/nnpa11xb9qccba29b2ds1vnrda364si0-atk-2.12.0
/nix/store/rz12s1niz67i3jifdj0n474sgjl5dlyx-gtk+3-3.12.2
/nix/store/96sjx4mbc86ccizncahw8gagxgi21b3m-libcanberra-0.30
/nix/store/gm9rywf8gs1fk5qy6sr5i9rcbm1fl7xb-atkmm-2.22.7
/nix/store/r9ldkmg06ry9anhq7yc7ffcir5cj2rzp-gtkmm-3.12.0
/nix/store/xra2kns4cgh111v3mgxlbbfrdrj6r8hh-pavucontrol-2.0
```
