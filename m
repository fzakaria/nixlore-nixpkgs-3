From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: some drivers have problems with llvm-3.7
Date: Tue, 08 Dec 2015 00:33:12 +0000
Message-ID: <11467.c162715421@nixpkgs.nixlore.dev>
In-Reply-To: <11467@nixpkgs.nixlore.dev>
References: <11467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11467#issuecomment-162715421
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-store -q --referrers` should give me what is using a particular path, correct?

If I follow my first noglu, it looks something like this:

```
~> nix-store -q --referrers /nix/store/8sxa34shq6zkdh8i6869mn3ksrx7qbbc-mesa-noglu-10.6.9
/nix/store/kv1b19hx18g8kwqb62v15hnrnnqw3369-mesa-noglu-10.6.9-drivers
~> nix-store -q --referrers /nix/store/kv1b19hx18g8kwqb62v15hnrnnqw3369-mesa-noglu-10.6.9-drivers
/nix/store/rz15qah68x7iw26vpl2ncl735j5s08kl-mesa-drivers+txc-10.6.9
~> nix-store -q --referrers /nix/store/rz15qah68x7iw26vpl2ncl735j5s08kl-mesa-drivers+txc-10.6.9
/nix/store/02jnd4xlawqxsslcv906gnb16yk5hk9s-nixos-15.09.753.18f1e6a
/nix/store/1r0g5ln2dbrviddh62gd86v0947c3vsq-nixos-15.09.760.ba0d05c
/nix/store/6zqyrrxfhy9h26rs2svl6127ici52wpa-nixos-15.09.760.ba0d05c
/nix/store/hnpzy54syzbspxgsywrrh80wyslj4k45-nixos-15.09.760.ba0d05c
/nix/store/hw8slvvsw3710x73b8840ssshmjzc642-nixos-15.09.760.ba0d05c
```

The other one looks like this:

```
~> nix-store -q --referrers /nix/store/jcigz9kr14vnqyjwsj8q3rfr4ac9ijbg-mesa-noglu-10.6.9
/nix/store/jcigz9kr14vnqyjwsj8q3rfr4ac9ijbg-mesa-noglu-10.6.9
/nix/store/s72qjbjpzf7lnjrfj8pcsly3srs1zvgx-cairo-1.14.2
/nix/store/mlmvn82lxbdnwi0izic6vix5n606gw6w-pango-1.36.8
/nix/store/0bawfajvmg9sys1x0wycxbhyqh8wlilq-gtk+-2.24.28
/nix/store/2v17m8j6vrmyd8665wqnk5gqrcgm2pnh-cairomm-1.11.2
/nix/store/3zbs04a23vxyxwg5k9bidr6rl0rbgxb1-xorg-server-1.17.2
/nix/store/pgzzd0dngibdzh8fba92c8a6dy8dh8cl-glu-9.0.0
/nix/store/6644803i3q2bi50hnb9vpq2bad48j4z2-qtbase-5.4.2
/nix/store/c492y93z1xyfspfw98a8233aciwv7k1d-qtsvg-5.4.2
/nix/store/a8v64ljpxjp52l3qdl3gf0s9m8qs07g8-qtdeclarative-5.4.2
/nix/store/gc4x40ar7kkrw9824fa8m41b13fa3lxs-gst-plugins-base-0.10.36
/nix/store/qik60ymyw7wm6c24wbyxibhjwp7yb3lk-qtmultimedia-5.4.2
/nix/store/8kkh7l5dh8jcc1fn7fpdn51vbx4i7kwz-qtlocation-5.4.2
/nix/store/v2i1bwa81b2aywdv9dzpwnbwdj34fk1q-qtsensors-5.4.2
/nix/store/hbf6qv1smm0icmd1b4k9a65fy18f0vzq-qtwebkit-5.4.2
/nix/store/kxk8902v47wlc8c4yazpa8s6rqyxd7c9-mesa-10.6.9
/nix/store/zhxkznndkxslvbgly1679alcr6cbxl0c-pangomm-2.34.0
/nix/store/rxyyaym10nlgipxy6nmnyslvpcp9jp62-gtkmm-2.24.4
/nix/store/nzc2177mndjcdm5jbcbz44dfzjsvc3k5-open-vm-tools-9.10.0-2476743
/nix/store/rz15qah68x7iw26vpl2ncl735j5s08kl-mesa-drivers+txc-10.6.9
```

I noticed that the mesa-drivers+txc is in both outputs.

So I did `nix-store -qR /nix/store/rz15qah68x7iw26vpl2ncl735j5s08kl-mesa-drivers+txc-10.6.9` and I am going to spare you the output (See https://gist.github.com/NeQuissimus/9f60d190f4dfa329036b if really curious), but this is where the two noglus seem to be coming from:

```
[...]
/nix/store/nmvg33m7xsd687wh6figf5hgiw1bj2qc-systemd-217
/nix/store/nrfya0bfgfv8qf4kxm0ngx1l11y506r6-libXext-1.3.3
/nix/store/xnhxsxi92b02szh8d6hs11dhmlx28jmj-libXxf86vm-1.1.4
/nix/store/8sxa34shq6zkdh8i6869mn3ksrx7qbbc-mesa-noglu-10.6.9
/nix/store/jcigz9kr14vnqyjwsj8q3rfr4ac9ijbg-mesa-noglu-10.6.9
/nix/store/jlilsfyc0cwik6bix13lrixrxzj90i79-libtxc_dxtn_s2tc-1.0
/nix/store/vwmsvqbc0phcqq2r56b0cg9rlsb2f8aw-ncurses-5.9
/nix/store/qyi57rvy210bkrkj7wfg4hqw9gs8aivr-llvm-3.6.2
[...]
```
