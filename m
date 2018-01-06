From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opera does not starts
Date: Sat, 06 Jan 2018 18:50:26 +0000
Message-ID: <33479.c355767199@nixpkgs.nixlore.dev>
In-Reply-To: <33479@nixpkgs.nixlore.dev>
References: <33479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33479#issuecomment-355767199
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TerkiKerel actually you might want to try just setting `LD_LIBRARY_PATH` yourself and see if that resolves the issue?

Something like (path taken from the `RUNPATH` in your `opera` binary):

```
$ LD_LIBRARY_PATH=$LD_LIBRARY_PATH:/nix/store/09fg6vjwv1fq875b6450gyqxd6mvdlzn-opera-48.0.2685.52/lib:/nix/store/6n2i3r811qk7rwv548cq8mkjy6y4ngfa-alsa-lib-1.1.5/lib:/nix/store/d1ghfd0m7nsn68s42xb8bx01vz2j28ps-atk-2.26.1/lib:/nix/store/xsc1vqqs5d72f1pjfds5sdf6qzjgqj7b-cairo-1.14.10/lib:/nix/store/yylfgx2vf0a7jhvrybfidhsw9l1fr9b2-cups-2.2.6-lib/lib:/nix/store/2si4avra3z5w9hz9wipyrbsq35jcc9vc-curl-7.57.0/lib:/nix/store/a0xkfv05rp8saarb1ik314p57ljqxywn-dbus-1.10.24-lib/lib:/nix/store/gy0dzs61plxccdyw7j6m699g9z2lif6d-expat-2.2.5/lib:/nix/store/93n4kksb0bkmx8j980pg1yxin4xfmzdn-fontconfig-2.12.1-lib/lib:/nix/store/gxyg8jmcfw3khyj1qi1sha15ysd8yvig-freetype-2.7.1/lib:/nix/store/v8ypi220jcdj3hvw55cjk6b29nin7l1j-gdk-pixbuf-2.36.7/lib:/nix/store/ciz98qjymi65iaq535nylgi36mx9m6jl-glib-2.54.2/lib:/nix/store/0nqrj2qacsdc9q9li611ad035vrx8xdf-gconf-2.32.4/lib:/nix/store/v2n1kfxk63p6ypwv3yi9yjp676hcsdyj-gtk+3-3.22.26/lib:/nix/store/x4cqrnzcvcc1lqvz41cp0dxqbnvsmhfk-libX11-1.6.5/lib:/nix/store/bp2pkcprw9wrp14pbfcbzqyqv6hbc6sx-libXScrnSaver-1.2.2/lib:/nix/store/mk0bgbf7y6ixygmr7yrkr0287bijmhdp-libXcomposite-0.4.4/lib:/nix/store/4hmx8hhk6dxdvckbx4y4z03v3lcycn2y-libXcursor-1.1.15/lib:/nix/store/ihc09b12dnl7a596shvanrw34bvnkgkm-libXdamage-1.1.4/lib:/nix/store/bbj04daarh3hszv6q4krv3rypp3yqv21-libXext-1.3.3/lib:/nix/store/8jhjp4v16arm59cww1s9aha6hbjz7cwr-libXfixes-5.0.2/lib:/nix/store/jkgrv5ga89j8z4wfh9c3qk5xm01qzcby-libXi-1.7.9/lib:/nix/store/h2p4nfvzn3fyqs5drmrn551avwcpyz2a-libXrandr-1.5.1/lib:/nix/store/wrbbi6rl6mkbykcbjc5wsl6nykhlys1k-libXrender-0.9.10/lib:/nix/store/75p8xhyid8j378qa91slqqxxa0il7h50-libXtst-1.2.3/lib:/nix/store/zjidmc2mj80myiw6r3k3dpgr8h6f6kqh-libxcb-1.12/lib:/nix/store/7k0mf06vicsadbhb822dhkx9qydkp05a-libnotify-0.7.7/lib:/nix/store/4slsczsbxrz3f3xyihjkqk8n8bcz9cg4-nspr-4.17/lib:/nix/store/y8y9aa0qw1c623gyxvgn21b5ryb6nv7h-nss-3.33/lib:/nix/store/ir2qdvcbj3zbgsicq3cdi2ccschxilw1-pango-1.40.14/lib:/nix/store/bg8v2akp47f9b2g8awwgbvawmqa0y5in-gcc-6.4.0-lib/lib:/nix/store/2a75pbs2x42qg9dg5g20fqyrvf8rznjz-systemd-234-lib/lib:/nix/store/4jbrigw8wma722fl58dzcp5y0wc9m585-libpulseaudio-11.0/lib opera
```

LMK if that works? O:)
