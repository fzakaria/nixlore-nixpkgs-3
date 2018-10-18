From: "Hinidu" <Hinidu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Unity3D: 5.6.1 -> 2017.4.10
Date: Thu, 18 Oct 2018 13:45:54 +0000
Message-ID: <48643.c431014437@nixpkgs.nixlore.dev>
In-Reply-To: <48643@nixpkgs.nixlore.dev>
References: <48643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48643#issuecomment-431014437
X-GitHub-Login: Hinidu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dywedir I'm quite new to nix packaging. Could you please explain how do you get this error? I've built project with `nix.useSandbox = true` (though it is true by default) and everything seems ok. This is the output of `patchelf --print-rpath libRL.so | sed 's/:/\n/g'`.
```
/nix/store/12zhmzzhrwszdc8q3fwgifpwjkwi3mzc-gcc-7.3.0-lib/lib
/nix/store/jmwk023hh33h39hd4flibhrsrhqyr2d5-gtk+-2.24.32/lib
/nix/store/3g2dd1l88v4084q4hiylvq3yhzfczk7k-gdk-pixbuf-2.36.7/lib
/nix/store/hhncd3f33scx5azdv503s34095wm7llj-glib-2.54.3/lib
/nix/store/lrj8z3qqlgfll272r2d0k207gvwdbk53-glu-9.0.0/lib
/nix/store/pbzpqfk3gj4sl118hg114l65nic3vdzs-nss-3.38/lib
/nix/store/g3l15hw9py3iqiyx650m1n9v0va5g4lq-nspr-4.19/lib
/nix/store/3g5pgxj751mlr8fafg7m01rk7jsaggf4-alsa-lib-1.1.5/lib
/nix/store/1isqf8j8syw2ikl5q7xmmfsk2hm35nbx-gconf-2.32.4/lib
/nix/store/8jbw3i61k3zh1wrn1bamd5k3dbg77asv-cups-2.2.6-lib/lib
/nix/store/cs699s49cis8knmx790kf7pyja9wcp41-libcap-2.25-lib/lib
/nix/store/9z9wj81zvhdpc177rljhb4chfwsr35dp-fontconfig-2.12.1-lib/lib
/nix/store/xc5wh9ld8xps6f3bi6fgd2rh22hr104z-freetype-2.7.1/lib
/nix/store/s96v1m6zjphfq3lpkfk7lfg2qcm15fbr-pango-1.40.14/lib
/nix/store/109rigjz7m9xkqrxy2igfv5ndc76ik7a-cairo-1.14.10/lib
/nix/store/p3hrkwk67zh7xv74bs4kxzlm3qj699r2-dbus-1.10.24-lib/lib
/nix/store/wvhjwpkywgxnbfvi8c4z5l1jic05cn4h-expat-2.2.5/lib
/nix/store/8c30dl4mmgm4rip1l08fvad9gca5sk2j-zlib-1.2.11/lib
/nix/store/204mmd3ldzm53m3vn51rdrhnj38l1pc7-libpng-1.2.57/lib
/nix/store/abxf29ma4nxw450f7si1nhkkczg3z7b9-systemd-237-lib/lib
/nix/store/agyxb6xzyq134s0dc1nqw0dvc6aq5d23-tbb-2018_U1/lib
/nix/store/fvrgx8j960w6hsj3fkm6qxrjp7rj4dq4-libX11-1.6.6/lib
/nix/store/wpx26sfsfjkn9bv4qiy19518v7158kh2-libXcursor-1.1.15/lib
/nix/store/g481hbwf2l7dsy50laih8sikjq943krv-libXdamage-1.1.4/lib
/nix/store/bz5qn0sackvx47z3m8n722sslz15scdn-libXfixes-5.0.3/lib
/nix/store/w0qlffps5ji58d5zfqn1k1hpizffn34x-libXrender-0.9.10/lib
/nix/store/nsx9vxv5l3qinxgpgkf64sqgw7pfnr5i-libXi-1.7.9/lib
/nix/store/x2l8x7sqy5pjhibrhq2lnmvnm8vpnbq6-libXcomposite-0.4.4/lib
/nix/store/phgnqbnvhlks0mw9j0xpyzz6yw1bx1gj-libXext-1.3.3/lib
/nix/store/3ql8yf0mp4x1b1d0iaa2q96vsq09dpk6-libXrandr-1.5.1/lib
/nix/store/py70fwpads5038ssyqz22xnpcsdxlirx-libXtst-1.2.3/lib
/nix/store/wjbbzf6h6xj3v6im7j0kpnaphm407b8n-libSM-1.2.2/lib
/nix/store/qghp78h8kkk4j3pwb9mj2cn2z4l7cp5m-libICE-1.0.9/lib
/nix/store/dxlmbd5knis67sjc4b7427w9aj2i5vmv-libxcb-1.12/lib
```
