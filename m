From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffado: prevent build tools from leaking into closure
Date: Tue, 18 Jun 2019 01:25:31 +0000
Message-ID: <63393.c502908829@nixpkgs.nixlore.dev>
In-Reply-To: <63393@nixpkgs.nixlore.dev>
References: <63393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63393#issuecomment-502908829
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this looks reasonable. Everything using JACK (including PulseAudio) will thank us.

```ShellSession
$ nix-store --query --requisites result
/nix/store/db2fz1d8hka8xcyw4755ks081ljxwgac-glibc-2.27
/nix/store/5pjs9xxfafd44falpdb84i83979bm6fv-gcc-7.4.0-lib
/nix/store/cm6x466hzrwcq61rsh3453fsph0ck1dd-zlib-1.2.11
/nix/store/8kf59z8q8g3hyc59pf0ixm5k3mm310fl-libxml2-2.9.9
/nix/store/8rp92p5ymdbb2rxj614m01g0ny9zpv3r-libsigc++-2.10.1
/nix/store/a8i076fl02y0p7bnbiii7f17ggm14lxy-pcre-8.43
/nix/store/kwl4klw1a0mqgarxqa8bq25kf7i6c5k9-libffi-3.2.1
/nix/store/v9fq83x2a11sv1hq4jb01yj5bfnidfd0-util-linux-2.33.2
/nix/store/qf3rwf9pzzsnaxn2iizwcqj1nm9w11l5-glib-2.60.2
/nix/store/f0i55s1fk9dgmlfjg0v39cn0s0l0aryb-glibmm-2.60.0
/nix/store/4wdkh0g4iw3k71s4a3wih0660b01lb5i-libxml++-3.0.1
/nix/store/avw23jg806xzlcbqqq6chgc3i899mhba-libconfig-1.7.2
/nix/store/gx27x5g28kbv9ap9avw9k9hmrgwi4cqc-libraw1394-2.1.2
/nix/store/hxkrphb3b6420msb95zbka1jhx22xm6j-libiec61883-1.2.0
/nix/store/z289spadcv4k0vd89dsz0229hg41xfrs-libavc1394-0.5.4
/nix/store/9nw5danx7b02gbxl96jc8hzr1mwnlyfk-ffado-2.4.1
```
