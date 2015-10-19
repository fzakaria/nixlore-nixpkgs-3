From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spurious downloads/NixOS manual rebuilds during rebuild-switch on trivial changes
Date: Mon, 19 Oct 2015 23:04:50 +0000
Message-ID: <10490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10490
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems quite related to #10034.

After editing `configuration.nix` in a trivial way (by changing the `networking.extraHosts` attribute), the subsequent `nixos-rebuild switch` yields what seems to be unreasonable consequences:

```
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/hxbvkb5cfrnda6cch6rnfd1nqffdpv44-mkfontscale-1.1.2.drv
  /nix/store/q2xb8x3sq5yqkcf5bgk620jxlidzpp6k-mkfontdir-1.0.7.drv
  /nix/store/23na5xq2b7zn85vrjkw0dbswcjyn3h5i-X11-fonts-builder.drv
  /nix/store/0ys4wx91vq87x5jb6plsjm7bwq2ya74j-X11-fonts.drv
  /nix/store/j0zgb4xs4jl23ndpkp4c54p6azbfasid-nixos-version.drv
  /nix/store/jscygf9hhbi5fhfgid3w6dy49aiy1xma-docbook-5.0.zip.drv
  /nix/store/991kb4fr9yxdq7yqwwv8xbq2j0mj0msf-docbook5-5.0.drv
  /nix/store/cxrvybknk4xlwdsw04ylm1kjr0xv1yqw-docbook-xsl-ns-1.78.1.tar.bz2.drv
  /nix/store/r415bi6wr1hg5x961klg6z8in277qgl1-docbook-xsl-ns-1.78.1.drv
  /nix/store/xq96lpqsxlccdlk79li1v3ymj5n378py-options-db.xml.drv
  /nix/store/krcg9lzwx5fy5ybc987bs1548dnh41ap-nixos-manpages.drv
  /nix/store/7mviy3kzzjfvdfv1irndxyxj36v2a06d-nixos-manual.drv
  /nix/store/qcx9djzcqyhq17h726xizp5xgyka8sp0-nixos-help.drv
  /nix/store/bmr6d5cg9q37ja060pk51amqgs9r2c1r-system-path.drv
  /nix/store/8a5xp6xgs9f7llmjbk2ir8jb57hjv6ps-dbus-conf.drv
  /nix/store/d1sn1ldzlqsvwynwyphh51mvdfivh94p-etc-file.drv
  /nix/store/d9l0rfkcxqwq419v15xdz0yn5sy5wx27-issue.drv
  /nix/store/kwcxw412cr0n8zisbfa7vhh9g8kz4hgh-unit-polkit.service.drv
  /nix/store/msrpk5mpspyza5yin7gg4nxz6lir422k-unit-dbus.service.drv
  /nix/store/v877zgh81dqiz56il2zrcyjic8m4w565-unit-nscd.service.drv
  /nix/store/x3nxdnc289aqhzcl8y7vvfdr47j6jf89-system-units.drv
  /nix/store/zgf6b22c8jlcnhblbjicw32mz7mnnv9a-etc-file.drv
  /nix/store/0yh1ghivqi6162yyf9gxlmyk2q685crj-etc.drv
  /nix/store/n6d431cbkpbg3dn78ah35z11xahxm1cb-nixos-15.09.git.ab118ae.drv
building path(s) ‘/nix/store/z5f9nrrwbh1dfalzvw4bij27qafrq0jd-etc-file’
building path(s) ‘/nix/store/dlz32a83vwf37fcanw0821968fa9brpf-etc-file’
building path(s) ‘/nix/store/ib17xaa68af42fa16p3cl5f0b6c3k7hf-issue’
building path(s) ‘/nix/store/0d8ma5v2pf97b3i3iff475dj1vagqf8v-nixos-version’
building path(s) ‘/nix/store/rihp63d84gf8gvdq8l1x9dibs8c0a47z-options-db.xml’
building path(s) ‘/nix/store/ggvrms6kpacpknrkpg920bfg52v047bg-mkfontscale-1.1.2’
building path(s) ‘/nix/store/46wv6aq82031264y9rjvrbh2321f3ng7-docbook-5.0.zip’
building path(s) ‘/nix/store/fb2raq51xidd351g8hfl1zkb0dbgci2r-docbook-xsl-ns-1.78.1.tar.bz2’
building path(s) ‘/nix/store/3pn0rj42zhq8zdk59c8izmkfb5rab17g-unit-nscd.service’
building path(s) ‘/nix/store/7jrzpiiflc3zapzvxaww0z13cnbj76yp-docbook5-5.0’
building path(s) ‘/nix/store/4lddn4l142yqd3hmr19pqp74jbwblwlp-docbook-xsl-ns-1.78.1’
building path(s) ‘/nix/store/3pcm1k91hbl1b38xq7hb4zvpfh43y4zf-nixos-manpages’
building path(s) ‘/nix/store/k2v3nvpz4zyyrahsclpl8dxcy8n7ffzi-nixos-manual’
building path(s) ‘/nix/store/gm4ljpvs1xd5jnflngr8r3wl3csscc9c-mkfontdir-1.0.7’
building path(s) ‘/nix/store/h8g4rmhld3q5m9hmnr2rs34w6f1kcxwr-X11-fonts-builder’
building path(s) ‘/nix/store/lxshkx9mkhx0xw4jbs82mricq0gv5r9s-X11-fonts’
building path(s) ‘/nix/store/yzwwpajniaxgsr6w68wl6j386v4glxcr-nixos-help’

building path(s) ‘/nix/store/044l5d2l55frzda5zzpfgwhmmlz4afnv-system-path’
building path(s) ‘/nix/store/vy3j4yb55h6lza0pwc86sl0zqppfnywv-dbus-conf’
building path(s) ‘/nix/store/d9r47xgbvbpwslva41j26qgr4wqdz7qi-unit-polkit.service’
building path(s) ‘/nix/store/2q4x7p0zw4kwx130jlkhsmijibn04rz4-unit-dbus.service’
building path(s) ‘/nix/store/9vkq59ccr3wf37bmzhjg0k1lklsmrs33-system-units’
building path(s) ‘/nix/store/cybvplvmkrfawk34j11fs6d6724im1dx-etc’
building path(s) ‘/nix/store/7394s9zs00acr1s1shgfv910a1b89gl7-nixos-15.09.git.ab118ae’
updating GRUB 2 menu...
stopping the following units: nscd.service
activating the configuration...
setting up /etc...
warning: not applying UID change of user ‘ntp’
reloading the following units: dbus.service
restarting the following units: polkit.service
starting the following units: nscd.service
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10490
