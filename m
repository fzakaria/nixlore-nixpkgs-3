From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: wrapPythonPrograms should not add (propagated) build inputs to wrappers
Date: Wed, 15 Apr 2020 14:28:52 +0000
Message-ID: <24128.c614073521@nixpkgs.nixlore.dev>
In-Reply-To: <24128@nixpkgs.nixlore.dev>
References: <24128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24128#issuecomment-614073521
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I tested this with:

```
$ nix-store -q --references $(nix-build -A system-config-printer)
/nix/store/an6bdv4phxsz14q2sk57iscl2dc7bnj1-glibc-2.30
/nix/store/idqwnnq6a1mzci2fi2rc26wqz9s0aa4a-glib-2.64.1
/nix/store/0byixyx6l833y9a7ah8ygbh4d4nfgcin-dconf-0.36.0-lib
/nix/store/ffli6m23501dkiznwlkf6n4xvrj02snr-bash-4.4-p23
/nix/store/vs4vj1yzqj1bkcqkf3b6sxm6jfy1gb4j-python3-3.7.7
/nix/store/0vvkfczaiyabpahvyr33174l3sa5g23q-python3.7-pycurl-7.43.0.3
/nix/store/3pp3c5d0pwk4ipp8bgfynggagy1fxnr1-cups-2.3.1-lib
/nix/store/gyb3cxcd7icmrhakxwr8vhz5snb65wm0-systemd-243.7-lib
/nix/store/xc4j8758l7j1b148w7s6s3fff11fcfxy-libusb-1.0.23
/nix/store/0xcgzj7waxd43j7zln6g01yk2n3j0jnv-cups-2.3.1
/nix/store/0y8x57dqhkvmvnwdjzgm29qs16cc49qq-python3.7-idna-2.8
/nix/store/2a2awg6gs0fs9ii27c9flyi2dmx1giqb-packagekit-1.1.13
/nix/store/kah2hha1zcbv0xvyq7fdx26gxd03002x-gdk-pixbuf-2.40.0
/nix/store/ly22x5s6v91i840xkkj82dhblkfgl79v-atk-2.35.1
/nix/store/y9sn0hll1m90zdi8bwa5126lmdkdp8i9-pango-1.44.7
/nix/store/2chzii7gwmlcii9x73l0v3bl7lf2awvb-gtk+3-3.24.14
/nix/store/2jxkc1nmsrqgks73xd5qipbfgbxwn3hr-python3.7-pycairo-1.18.2
/nix/store/39mcxzz3c9jl1l6mcjjp6fxdcdsm4la3-libnotify-0.7.9
/nix/store/3qc9gwvx8q6l9gvab6wz3kdh59w3yiff-python3.7-pyasn1-0.4.8
/nix/store/4lxvmqjiyl4fn6y4ahn73l7lnwirk7kl-python3.7-pyparsing-2.4.6
/nix/store/52j9x8h9zns2fqyxviykiy8xk0bfi8dq-python3.7-cryptography-2.8
/nix/store/jdcakzdld6vqfxf20955zr0vmx784l5k-python3.7-certifi-2019.11.28
/nix/store/mc19qkhynfqxr5ahf6aq4gvqx0pchxyp-python3.7-pysocks-1.7.1
/nix/store/7id8199q8qrqiglfy70jz4hi8fyhvf8z-python3.7-urllib3-1.25.8
/nix/store/83b3i3va04piqqzmnaddfg6kl6mdpmnx-python3.7-chardet-3.0.4
/nix/store/9jkqr940w4wm2q5pppc16kr523xcxa9l-python3.7-pysmbc-1.0.19
/nix/store/whv9wb1anihmjvc27y52m6a1xpa52sb7-python3.7-six-1.14.0
/nix/store/a2hxq0806qc0p3rkqnlrw8n4159jsgbh-python3.7-packaging-20.1
/nix/store/a7dwk7qamr2j7220rsfvn8w386b8a3lc-librsvg-2.48.0
/nix/store/chz6kkn6d4bkv15617vfh42136npljkx-python3.7-pycparser-2.19
/nix/store/r4vrzisk85nfkmmafvvi348czb8l4p86-gobject-introspection-1.64.0
/nix/store/g5142vy7c74iccsy7gp3qxnqpg0c7nlb-python3.7-pygobject-3.36.0
/nix/store/g8z73q8hw68a6i3x9d3i60w1qsm0353x-python3.7-pyOpenSSL-19.1.0
/nix/store/imlzmgaamsqgbpq9c9la99kpqr2b23fl-cups-filters-1.25.12
/nix/store/k83j6l5nm7rsihnb6kkjq8zj7sxb73d1-python3.7-cffi-1.14.0
/nix/store/lrn8fdgaah6s02yb4k4jn6w7yb6sw30j-python3.7-dbus-python-1.2.12
/nix/store/ncq6yw63wp0lx6h340yr81klwjdrrk73-python3.7-requests-2.22.0
/nix/store/vl89jisdz2dgnp730h1d8gdfr786r5n0-python3.7-pycups-1.9.73
/nix/store/zccj90brw03wf706n4yi1p9wd2y1mxpy-libsecret-0.20.1
/nix/store/0iyf3mn3qk1sq83nnhgvp3nh4r6yzfsw-system-config-printer-1.5.12
```

And I see no `.dev` references there.
