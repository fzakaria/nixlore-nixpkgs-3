From: "gabriel-laddel" <gabriel-laddel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: An experience with NixOS.
Date: Wed, 12 Nov 2014 00:09:17 +0000
Message-ID: <4952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4952
X-GitHub-Login: gabriel-laddel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm leaving this here in hopes that it'll be useful to someone. I didn't see anything in the NixOS manual that would indicate that I'd run into this class of problems while using it (granted, I've not read it in detail, but it's largely unreadable and overall, the whole codebase is poorly documented - attempting to discern the intent of the programmers isn't worth my time anymore, eg, where is the BNF form for the Nix language? What was so wrong with existing languages that a new one had to be invented. Where are the design documents? Perhaps I'm just not looking hard enough... in any case, looking hasn't proved useful, and reading the sources has revealed only a complete and utter disregard for quality.).

Cheers.
``` common-lisp
;;; Emacs
;;; ============================================================================
;;; First, why am I building from source when NixOS has emacs-24.4 as a package?
;;; 
;;; 1) you cannot M-. into the C sources.
;;; 2) info pages are not built by default.
;;; 3) pdf, postscript viewing via doc-view doesn't work.
;;; 
;;; The goal here is to have this (SBCL) code run without errors

(defun rp (shell-command-string)
  (uiop:run-program shell-command-string :output :string))

(defun rp-in-dir (commands dir)
  (dolist (shell-command commands)
    (rp (format nil "cd ~A && ~A" dir shell-command))))

(defun build-emacs ()
  (rp "curl http://ftp.gnu.org/gnu/emacs/emacs-24.4.tar.gz > ~/quicklisp/local-projects/emacs-24.4.tar.gz")
  (rp "cd ~/quicklisp/local-projects/ && tar zxvf emacs-24.4.tar.gz")
  (rp-in-dir '("./configure"
           "make"
           "make install")
         "~/quicklisp/local-projects/emacs-24.4/"))

;;; at the ./configure step the following error occurs,
;;; 
;; configure: error: You seem to be running X, but no X development libraries
;; were found.  You should install the relevant development files for X
;; and for the toolkit you want, such as Gtk+ or Motif.  Also make
;; sure you have development files for image handling, i.e.
;; tiff, gif, jpeg, png and xpm.
;; If you are sure you want Emacs compiled without X window support, pass
;;   --without-x
;;; 
;;; I need X support, which my current binary has via the NixOS build farms. 
;;; Let's see what they're doing to get it compile,
;;; 
;;; https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/editors/emacs-24
;;; 
;;; NOTE:
;;; regarding #3, though I'm running on X, there isn't png support in doc-view.
;;; I can open other PNG files in Emacs. I don't know the origin of this
;;; problem, it may be Emacs, whatever. I'll settle for having a working build
;;; that /should/ work and punts the problem into emacs-land.
;;; 
;;; Anyway, the relevent files,
;;; 
;;; - builder.sh: swiches out the usual C resources for Nix's C resources by
;;;               modifying Emacs's Makefiles directly.
;;;              
;;; - default.nix: the relevent bits,
;;; 
;; { stdenv, fetchurl, ncurses, x11, libXaw, libXpm, Xaw3d
;; , pkgconfig, gtk, libXft, dbus, libpng, libjpeg, libungif
;; , libtiff, librsvg, texinfo, gconf, libxml2, imagemagick, gnutls
;; , alsaLib, cairo
;; , withX ? !stdenv.isDarwin, withGTK ? true
;; }:
;; 
;; assert (libXft != null) -> libpng != null;   # probably a bug
;; assert stdenv.isDarwin -> libXaw != null;    # fails to link otherwise
;; 
;; [...]
;; 
;;   buildInputs =
;;     [ ncurses gconf libxml2 gnutls alsaLib pkgconfig texinfo ]
;;     ++ stdenv.lib.optional stdenv.isLinux dbus
;;     ++ stdenv.lib.optionals withX
;;       [ x11 libXaw Xaw3d libXpm libpng libjpeg libungif libtiff librsvg libXft
;;         imagemagick gtk gconf ]
;;     ++ stdenv.lib.optional (stdenv.isDarwin && withX) cairo;
;; 
;;   configureFlags =
;;     ( if withX && withGTK then
;;         [ "--with-x-toolkit=gtk" "--with-xft"]
;;       else (if withX then
;;         [ "--with-x-toolkit=lucid" "--with-xft" ]
;;       else
;;         [ "--with-x=no" "--with-xpm=no" "--with-jpeg=no" "--with-png=no"
;;           "--with-gif=no" "--with-tiff=no" ] ) );
;; 
;; [...]
;; 
;;; of course NixOS distributes a binary and their build farm is configured
;;; differently than mine - meaning that running "./configure
;;; --with-x-toolkit=gtk --with-xft" and "./configure --with-x-toolkit=lucid
;;; --with-xft" on my box both fail with the previously seen error.
;;; 
;;; this http://askubuntu.com/questions/375978/x11-development-libraries
;;; link indicates the neccecary codebases to build a sane Emacs,
;;; 
;;;  libpthread-stubs0 libpthread-stubs0-dev libx11-dev libx11-doc libxau-dev
;;;  libxcb1-dev libxdmcp-dev x11proto-core-dev x11proto-input-dev
;;;  x11proto-kb-dev xorg-sgml-doctools xtrans-dev
;;; 
;;; Normally I'd install them via the package manager, which I tried, but nix
;;; doesn't have anything useful in its repos.[0]
;;;
;;; Is there anyway out of this mess, satifying requirements 1-3 that doesn't
;;; force me to end up downloading and building X development libs + its 
;;; requirements etc. etc. myself?
;;; 
;;; SBCL
;;; ============================================================================
;;;
;;; I need to build SBCL-1.2.5 with threads and all the debug goodies, which
;;; corresponds to the script below (I've run this on Ubuntu previously - it
;;; works there).

(defun build-sbcl ()
  "Builds SBCL-1.2.5 from source"
  (aif (probe-file (qlpp "/sbcl"))
       (error "a SBCL repo already exists at ~a. Remove it before retrying." it)
       (rp-in-dir
    '("cd .. && git clone https://github.com/sbcl/sbcl.git"
      "git fetch origin 7db8f1a3d92c23a2459eef8fd899ac542c926d3c" ;; SBCL-1.2.5
      "git reset --hard FETCH_HEAD"
      "sh make.sh --with-sb-xref-for-internals --with-sb-threads --with-sb-qshow --with-sb-eval --with-sb-source-locations"
      "cd /doc/manual && make"
      "INSTALL_ROOT=/usr/local sh install.sh")
    (qlpp "/sbcl"))))

;;; this fails its sb-posix self-test with the output,
;;; 
;;; https://gist.githubusercontent.com/gabriel-laddel/dae75ab973af976b29c9/raw/7c5844d3d52a52c9618bf28faac5a734a3dac43f/gistfile1.txt
;;;
;;; NixOS has a script that builds SBCL from source, but it builds 1.2.0 and on
;;; further inspection they just disable the sb-posix tests.[1]
;;;
;;; I looked online and didn't see anything that would aid in fixing this.[2]
;;; 
;;; Stumpwm
;;; ============================================================================
;;;
;;; Until SBCL builds I can't compile stumpwm, but if someone has experience
;;; with this on nixos using SBCL-1.2.5 I'd be interested in knowing about it.
;;; 
;;; Conclusion
;;; ============================================================================
;;;
;;; I was asking about NixOS on the freenode channel #lisp a few days ago and
;;; it seems that they fuck with the C toolchain, breaking who knows what.[3]
;;; 
;;; The lack of the libraries I need is probably due to the difficulty of adding
;;; packages to NixOS, stemming from this arrangement. If someone knew of a hack
;;; or two to get me out of this mess and get Emacs-24.4, SBCL-1.2.5 and a
;;; recent version of Stumpwm compiling as previously specified on NixOS, I'd
;;; appreciate it.
;;;
;;; If this class of errors will emerage for as long as I use nixos, I'd like
;;; to know.
;;;
;;; Footnotes
;;; ============================================================================
;;;
;;; [0] nothing.
;;; 
;; MM> (let* ((store (uiop:run-program "ls /nix/store/" :output :string)))
;;        (filter (curry #'regex-matches "libx") (split "\\n" store)))
;; 
;; ("025ah2sy92hhn4qdjcrrvn29alr5ph81-libxkbcommon-0.3.1.tar.xz.drv"
;;  "03g8p62kmza4qx279d24mmnbawb1fvy2-libxcb-1.10.tar.bz2.drv"
;;  "116pxnak2kanp949fdvbzjh9ifxzrdl6-libxml2-2.9.1"
;;  "13pj0frvshivri4kn5n10wvqfmad5k0m-libxslt-1.1.28.drv"
;;  "1d9f8pcih74kdblqmqr0kjfhg2sly99c-libxfce4ui-4.10.0"
;;  "1qb8mpvw6bf6fc0h3lfmzky11rdky34z-libxfce4util-4.10.1.drv"
;;  "1ynkvn8yk3w2fhdynzzly9vdgyaamr21-libxfcegui4-4.10.0.drv"
;;  "20d7sf4cv3qndb64j9i3smd20vqycc2l-libxkbfile-1.0.8.drv"
;;  "2i6wskddvsgdqbjh18426ziv8xj03yn6-libxkbfile-1.0.8.drv"
;;  "2ilf5l5bn4dqc003gl32prhn97xp204i-libxklavier-5.3"
;;  "2sx34g9vm6mr3d75cph2jfb7kg6rs5aw-libxfce4ui-4.10.0"
;;  "36m59sl2y2dr1klrv47jfjq79rcgdv1a-libxml2-2.9.1.drv"
;;  "43df9c0xfdv6cwfm2jzbwqfpw2bzwlrd-libxfcegui4-4.10.0.tar.bz2.drv"
;;  "4fh3yf7v53lmdc594k676521lvz50ri9-libxml2-2.9.1"
;;  "4jspvhi9rnf7jax006zgvcalrgg9hm4g-libxcb-1.10.drv"
;;  "4l1mwx2873n7r3sm2xdw44v3lgp6hk8l-libxslt-1.1.28.drv"
;;  "4xg2qzgdvi78jkwjz7rvw66svzhkh5b8-libxklavier-5.3.tar.xz.drv"
;;  "53nnhm4c7sazhhqsiiywvcbdm8ymn8rh-libxkbfile-1.0.8"
;;  "5grpva6kminnffssy2syfmhbss6kidim-libxslt-1.1.28.tar.gz.drv"
;;  "5jlj75jcj5gq0df73yqfdzg37imyhi61-libxkbfile-1.0.8"
;;  "5jski72yiczcpa2wigiz4a41pcwhd5fa-libxfce4util-4.10.1.drv"
;;  "6d6k56c5g2p6gvwlwcj7a8n6bsc8p2gv-libxslt-1.1.28.drv"
;;  "6q17hlx5vm47rfnrf08l1rg66wjld11i-libxklavier-5.3"
;;  "6s9iiry37r1vy2k56rqh5jhl5ycr6hak-libxfce4util-4.10.1"
;;  "73bzr16i6f598jmpa1g8rln8rl5zxj2k-libxkbfile-1.0.8.tar.bz2.drv"
;;  "76vjqzbgxw61d386py8xjxjwqp2sia4n-libxklavier-5.3.tar.xz.drv"
;;  "7k0n1h5vd0iqq5s326kqwpk340pfgh2g-libxkbfile-1.0.8.tar.bz2.drv"
;;  "7ljw10rz8c4sj4rvdfgisy08q9hnv3pj-libxml2-2.9.1.drv"
;;  "86256ibvvlwfa01dixpxkbg8lhwn2xyn-libxml2-2.9.1.tar.gz.drv"
;;  "8b3f3r9qyyfpnp7srzavyc9ybfcmflkz-libxshmfence-1.1.drv"
;;  "8i705ypc81ac1v26zqc88jv3v0wk6l9y-libxml2-2.9.1.drv"
;;  "979p25zawcplfr4y1dfcaj29m1zh1hzr-libxklavier-5.3"
;;  "9smp7kdq5s4fv29dx8apbk0lci97bihk-libxcb-1.10.tar.bz2.drv"
;;  "9ybayp5y0q31520j3bj2vw6izpvcnhlc-libxcb-1.10"
;;  "a51n8sg88cvif0arnfx8yr43bzzppha4-libxml2-2.9.1.tar.gz.drv"
;;  "a8akbq6qc4mrh9kcd5akgb5nlf2p5nva-libxfcegui4-4.10.0"
;;  "ah0d8w1w75sawxb7irm1wy94q7ic4p5s-libxslt-1.1.28"
;;  "ajg296g19d9a1gap1gjfqf47yd4fhb6i-libxslt-1.1.28.tar.gz.drv"
;;  "b1w1x37caijzyn5qbaqnyaigkfs73shb-libxfce4util-4.10.1.drv"
;;  "b335b34h3xrw40p716qxkz2kpish5cxz-libxml++-2.37.1.drv"
;;  "bcqby8a58s1f6djd1n2c0xlwip72xzrl-libxcb-1.10"
;;  "bf3m978jififr7bb0zlplbprhll2l3b3-libxml2-2.9.1"
;;  "ccdkyv0igd1sc32n4n6gv5bksirdy6ib-libxkbcommon-0.4.2"
;;  "cxkx18509jylydsqcl09xnmgjy0kdj37-libxklavier-5.3.drv"
;;  "czg9czdpf9qw0kihs48j8v748lh8q42r-libxml++-2.37.1.tar.xz.drv"
;;  "d0s1yhb3vzkyhnkzhpjik52hvmr8z1dq-libxklavier-5.3.drv"
;;  "d6qpj567ldd0rmf5flw974bzn7lqdq5n-libxfcegui4-4.10.0"
;;  "d9kmn518ni0mjxymlh0zibb6fvgqiqmk-libxcb-1.10"
;;  "dy4kxm5p723wh35vpm0p022b38kdx6id-libxkbcommon-0.3.1"
;;  "fb41n9q0vyqknv9fh29h9jqq1bv46g2g-libxml2-2.9.1.tar.gz.drv"
;;  "fbf5wn8xpd9xpxbzwghs47gx4agfflf6-libxslt-1.1.28.drv"
;;  "fkmvmjchjbxr2hq1lzzj402ib7x0w478-libxshmfence-1.1"
;;  "fqbpi5d449rlj8kg5nxyvx6ldlnpvamb-libxshmfence-1.1.tar.bz2.drv"
;;  "gbjr9ajg4ncdvg8l77jwnqzny6jqjksf-libxml2-2.9.1.drv"
;;  "gzfn3syyivx8inws6pd7zia4kx2zqnw3-libxml2-2.9.1.tar.gz.drv"
;;  "h072phnwz6rvczzp2dvcwdi295mynkji-libxkbcommon-0.3.1.tar.xz.drv"
;;  "i1azqjiw6zwhhsxyh013hy93v7ijl5bd-libxml2-2.9.1.tar.gz.drv"
;;  "i990bngxygjsb7yxqmkyh4nwcwrf7lxz-libxml2-2.9.1.drv"
;;  "i9si4aqryz1506sqbkpfm87f5sxqjd7z-libxfce4ui-4.10.0.tar.bz2.drv"
;;  "iv4y7634vlpxqc5w48kifq4hn4zwm66k-libxml-1.1.7.zip.drv"
;;  "izn7kqmqnl3k4bnybjc3nyq69wrlc3yr-libxfcegui4-4.10.0.drv"
;;  "jc1qkmijvwc23sjfsc0fpfiyxvni6d8f-libxfce4util-4.10.1"
;;  "jlkj7hb36ck0p4n70lalrxfhm0krvdgr-libxfce4ui-4.10.0.tar.bz2.drv"
;;  "jzy80nbc78aa5lf4nsmr0jbj6rid12i2-libxml2-2.9.1"
;;  "k5c2wziyxs2zi2kbbki5zlmvfj84jjfa-libxkbfile-1.0.8"
;;  "kmc9vhj9rbvhs2mvyz67svsbvvxka045-libxml2-2.9.1"
;;  "krpi62lv7v0phmsld2ncjglwnv5290dq-libxcb-1.11"
;;  "kslq0annwr9qwx2zmqb5mbwcf8jsv2fj-libxkbcommon-0.4.2.drv"
;;  "kx14dfzmgf77gy9iic2n2k9ps1dhls3d-libxslt-1.1.28.tar.gz.drv"
;;  "kxm2402s1hsvaqlzj9w1wv0whf5gh79y-libxfce4util-4.10.1.tar.bz2.drv"
;;  "l6pcl98zm53vp7x93h1z043j6d6j8p5z-libxkbfile-1.0.8.tar.bz2.drv"
;;  "lhil0gadk8ys8j0v92pr27i2xcmdpp7f-libxcb-1.10.drv"
;;  "lwmgd7nfy5jnvi3zmdd3f24slcvy61j0-libxfcegui4-4.10.0.tar.bz2.drv"
;;  "m36bszgr0s0j13247ks2wjplb994im54-libxfce4ui-4.10.0.drv"
;;  "mcjn7v7kvalfxjqnzqsnpic4nhcizp7f-libxml2-2.9.1.drv"
;;  "mmhlb82z354z0whnzb3p34v397jk62ls-libxfce4util-4.10.1.tar.bz2.drv"
;;  "n5gnxw5v44p3k19crwg84c8l5dksrfpf-libxfce4util-4.10.1.tar.bz2.drv"
;;  "n6w0h59g15zqdpflc33nsyvi1yl5mrjs-libxkbfile-1.0.8.drv"
;;  "n9xij30r8z1liacqrk4zcfp1by1pj8z8-libxfcegui4-4.10.0"
;;  "ngx01x949v8lw4a5gdz7i6430klzsfix-libxslt-1.1.28.tar.gz.drv"
;;  "nilzpw1vrwhj89zm1q4xpijyz2ybkgxg-libxslt-1.1.28.tar.gz.drv"
;;  "nsrr7wgbsla23ijm31i3ny73hs3krp4i-libxfce4ui-4.10.0.drv"
;;  "pv7j4w7c98jx0qjcg10w9x5zmf9xdyqr-libxml2-2.9.1.drv"
;;  "q83lm1x1dn6s2x9skq91x2x7pwhcxn4q-libxkbcommon-0.3.1.drv"
;;  "qa6mk841n0rh060knb99qwjj2diyw0qs-libxcb-1.11.drv"
;;  "rl7xmd7c8ndw58f5n5lyh331473mzgg5-libxfce4util-4.10.1"
;;  "sg4sa9saidaxb1jnh9gzc0y07z650dk2-libxslt-1.1.28.drv"
;;  "v6nlndqwa5wqvw6q4bi0c0w09xq7bysf-libxfce4ui-4.10.0.tar.bz2.drv"
;;  "vw5dn0fqxaw6gxciilc1w0ycc88x4jsg-libxkbcommon-0.3.1.drv"
;;  "w2f5i41g0w1pyaks4icwv5rizxnfqaps-libxml2-2.9.1"
;;  "w9l2nnz3yzcpqarh26z9vzw1mv97jyq9-libxcb-1.11.tar.bz2.drv"
;;  "x0zd0ckzzgb9v8lsnnk3gahv0v2rcjnz-libxfcegui4-4.10.0.tar.bz2.drv"
;;  "x18dj0glsj8krc0la6x5q9jcd5i3awm4-libxklavier-5.3.drv"
;;  "x49n7gaj0idi9a2fjs3355fcv3blk7mg-libxklavier-5.3.tar.xz.drv"
;;  "x4aqdmrxg1k4jrnlq1pnz8d5pqgnmqii-libxkbcommon-0.4.2.tar.xz.drv"
;;  "xp4n5m67dfgcs4ybml382d3d6zfgyj4c-libxfcegui4-4.10.0.drv"
;;  "y2dwvqc8bj5iwqjgwy3pwpzlf6cm94im-libxfce4ui-4.10.0.drv"
;;  "y6r4c4nl4n6vx5nn82c6mk3k48d1kx7x-libxml2-2.9.1.drv"
;;  "z8kqkww1wqy6avcpz03c4zzqkia0jzms-libxml2-2.9.1"
;;  "zb7shk46j031c83rryjd7fyz7p1dvpif-libxcb-1.10.tar.bz2.drv"
;;  "zfgajiys8pz60ri3kpcpw55lslzn1w0b-libxml2-2.9.1.drv"
;;  "zhsl1w9lkjh44ihz27xgbxd37b89dvny-libxfce4ui-4.10.0"
;;  "zrds416mqwmx5fz3s06bvw5yc44i0b07-libxcb-1.10.drv")
;;
;;;
;;; and,
;;; 
;; MM> (filter (lambda (s) (let* ((r (scan "x[a-zA-Z0-9]*" s))) (and r (= 0 r))))
;;             (split "\\n" (nix-packages))) ;; = "nix-env --query --available"
;;
;; '("x11-ssh-askpass-1.2.4.1" "x11perf-1.5.4" "x11vnc-0.9.13" "x264-20130424_2245"
;;  "x2vnc-1.7.2" "x2x-1.27" "x86info-1.30" "xaos-3.6" "xapian-1.0.23"
;;  "xapian-1.2.8" "xapian-bindings-1.0.23" "xapian-bindings-1.2.8"
;;  "xapian-bindings-1.2.8" "xar-1.5.2" "xaralx-0.7r1785" "xarchive-0.2.8-6"
;;  "xarchiver-0.5.3" "xauth-1.0.9" "xautolock-2.2" "xawtv-3.103"
;;  "xbacklight-1.2.1" "xbase-3.1.2" "xbindkeys-1.8.6" "xbitmaps-1.1.1"
;;  "xbmc-13.2" "xbmc-13.2" "xbmc-plugin-advanced-launcher-2.5.7"
;;  "xbmc-plugin-genesis-2.1.3" "xbmc-plugin-svtplay-4.0.6" "xboard-4.7.3"
;;  "xboxdrv-0.8.5" "xburst-tools-2011-12-26" "xc3sprog-748" "xcalib-0.8"
;;  "xcape-git-2013-05-30" "xcb-proto-1.11" "xcb-util-0.3.9"
;;  "xcb-util-cursor-0.1.1" "xcb-util-image-0.3.9" "xcb-util-keysyms-0.3.9"
;;  "xcb-util-renderutil-0.3.9" "xcb-util-wm-0.4.1" "xchainkeys-0.11"
;;  "xchat-2.8.8" "xchm-1.23" "xclip-0.12" "xclock-1.0.7" "xcmiscproto-1.2.2"
;;  "xcmsdb-1.0.4" "xcompmgr-1.1.6" "xconq-7.5.0-0pre.0.20050612" "xcruiser-0.30"
;;  "xcursor-themes-1.0.4" "xcursorgen-1.0.6" "xdaliclock-2.41" "xdelta-3.0z"
;;  "xdg-user-dirs-0.15" "xdg-utils-1.1.0-rc1" "xdm-1.1.11" "xdo-0.3"
;;  "xdotool-2.20101012.3049" "xdpyinfo-1.3.1" "xdriinfo-1.0.4" "xdummy"
;;  "xerces-c-3.1.1" "xev-1.2.1" "xextproto-7.3.0" "xeyes-1.1.1"
;;  "xf86-input-evdev-2.8.4" "xf86-input-joystick-1.6.2"
;;  "xf86-input-keyboard-1.8.0" "xf86-input-mouse-1.9.1" "xf86-input-mtrack-0.3.0"
;;  "xf86-input-multitouch-20110312" "xf86-input-synaptics-1.7.6"
;;  "xf86-input-vmmouse-13.0.0" "xf86-input-void-1.4.0" "xf86-input-wacom-0.26.1"
;;  "xf86-video-ark-0.7.5" "xf86-video-ast-0.98.0" "xf86-video-ati-7.4.0"
;;  "xf86-video-cirrus-1.5.2" "xf86-video-dummy-0.3.7" "xf86-video-fbdev-0.4.4"
;;  "xf86-video-geode-2.11.16" "xf86-video-glide-1.2.2" "xf86-video-glint-1.2.8"
;;  "xf86-video-i128-1.3.6" "xf86-video-intel-2.21.15" "xf86-video-intel-2.99.912"
;;  "xf86-video-mach64-6.9.4" "xf86-video-mga-1.6.3"
;;  "xf86-video-modesetting-0.9.0" "xf86-video-neomagic-1.2.8"
;;  "xf86-video-nested-2012-06-15" "xf86-video-newport-0.2.4"
;;  "xf86-video-nouveau-1.0.10" "xf86-video-nv-2.1.20"
;;  "xf86-video-openchrome-0.3.3" "xf86-video-qxl-0.1.2" "xf86-video-r128-6.9.2"
;;  "xf86-video-savage-2.3.7" "xf86-video-siliconmotion-1.7.7"
;;  "xf86-video-sis-0.10.7" "xf86-video-suncg6-1.1.2" "xf86-video-sunffb-1.2.2"
;;  "xf86-video-tdfx-1.4.5" "xf86-video-tga-1.2.2" "xf86-video-trident-1.3.6"
;;  "xf86-video-v4l-0.2.0" "xf86-video-vesa-2.3.3" "xf86-video-vmware-13.0.2"
;;  "xf86-video-voodoo-1.2.5" "xf86-video-wsfb-0.4.0" "xf86bigfontproto-1.2.0"
;;  "xf86dgaproto-2.1" "xf86driproto-2.1.1" "xf86miscproto-0.9.3"
;;  "xf86vidmodeproto-2.3.1" "xfce4-appfinder-4.10.1" "xfce4-battery-plugin-1.0.0"
;;  "xfce4-cpufreq-plugin-1.0.0" "xfce4-datetime-plugin-0.6.1"
;;  "xfce4-dev-tools-4.10.0" "xfce4-icon-theme-4.4.3" "xfce4-mixer-4.10.0"
;;  "xfce4-notifyd-0.2.4" "xfce4-panel-4.10.1" "xfce4-power-manager-1.3.0"
;;  "xfce4-screenshooter-1.8.1" "xfce4-session-4.10.1" "xfce4-settings-4.10.1"
;;  "xfce4-systemload-plugin-1.1.1" "xfce4-taskmanager-1.0.1"
;;  "xfce4-terminal-0.6.3" "xfce4-xkb-plugin-0.5.6" "xfconf-4.10.0"
;;  "xfdesktop-4.10.2" "xfe-1.37" "xfig-3.2.5b" "xfontsel-1.0.5" "xfs-1.1.3"
;;  "xfsprogs-3.2.1" "xfwm4-4.10.1" "xgamma-1.0.5" "xhost-1.0.6" "xhtml1-20020801"
;;  "xine-lib-1.2.4" "xine-ui-0.99.7" "xineramaproto-1.2.1" "xinetd-2.3.15"
;;  "xinit-1.3.3" "xinput-1.6.1" "xinput_calibrator" "xiphos-3.2.2"
;;  "xkb-switch-1.2" "xkbcomp-1.2.4" "xkbevd-1.1.3" "xkbprint-1.0.3"
;;  "xkbutils-1.0.4" "xkeyboard-config-2.11" "xkill-1.0.4" "xlaunch"
;;  "xlibs-wrapper" "xlockmore-5.43" "xlsatoms-1.1.1" "xlsclients-1.1.3"
;;  "xlsfonts-1.0.4" "xmacro-0.3pre20000911" "xmessage-1.0.4" "xml-rpc-1.6.8"
;;  "xmlindent-0.2.17" "xmlroff-0.3.98" "xmlrpc-c-1.25.27" "xmlsec-1.2.20"
;;  "xmlstarlet-1.6.1" "xmlto-0.0.25" "xmobar-0.22.1" "xmobar-0.22.1"
;;  "xmobar-0.22.1" "xmodmap-1.0.8" "xmoto-0.5.10" "xmove-2.0b2" "xmp-4.0.7"
;;  "xmpp.py-0.5.0rc1" "xnee-3.19" "xneur-0.13.0" "xneur-0.8.0" "xonotic-0.7.0"
;;  "xorg-cf-files-1.0.5" "xorg-docs-1.7" "xorg-server-1.14.7"
;;  "xorg-sgml-doctools-1.11" "xorg-sys-opengl-3" "xorriso-1.3.8" "xoscope-2.0"
;;  "xosd-2.2.12" "xournal-0.4.8" "xpdf-3.03" "xpf-0.2" "xplanet-1.3.0"
;;  "xpr-1.0.4" "xpra-0.11.6" "xprop-1.2.2" "xproto-7.0.26" "xpwn-0.5.8git"
;;  "xrandr-1.4.3" "xrdb-1.1.0" "xrefresh-1.0.5" "xrestop-0.4" "xsane-0.999"
;;  "xscreensaver-5.30" "xsel-1.2.0" "xset-1.2.3" "xsetroot-1.1.0" "xskat-4.0"
;;  "xsokoban-3.3c" "xsynth-dssi-0.9.4" "xterm-312" "xtitle-0.2" "xtrace-1.3.1"
;;  "xtrans-1.3.4" "xulrunner-31.0" "xvfb-run" "xvidcap-1.1.7" "xvidcore-1.3.2"
;;  "xvinfo-1.1.2" "xwd-1.0.6" "xwininfo-1.1.3" "xwud-1.0.4" "xxdiff-4.0"
;;  "xylib-1.3" "xz-5.0.5")
;;;
;;; [1] https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/sbcl/1.2.0.nix
;;; 
;;;     I don't know sed but ran the scripts on my local SBCL dir and checked
;;;     the git changeset - they just remove the source for the tests
;;;     completely. The relevent bits from the .nix file:
;;;
;;   # SBCL checks whether files are up-to-date in many places..
;;   # Unfortunately, same timestamp is not good enough
;;   sed -e 's@> x y@>= x y@' -i contrib/sb-aclrepl/repl.lisp
;;   sed -e '/(date)/i((= date 2208988801) 2208988800)' -i contrib/asdf/asdf.lisp
;;   sed -i src/cold/slam.lisp -e \
;;     '/file-write-date input/a)'
;;   sed -i src/cold/slam.lisp -e \
;;     '/file-write-date output/i(or (and (= 2208988801 (file-write-date output)) (= 2208988801 (file-write-date input)))'
;;   sed -i src/code/target-load.lisp -e \
;;     '/date defaulted-fasl/a)'
;;   sed -i src/code/target-load.lisp -e \
;;     '/date defaulted-source/i(or (and (= 2208988801 (file-write-date defaulted-source-truename)) (= 2208988801 (file-write-date defaulted-fasl-truename)))'
;; 
;;   # Fix the tests [editor's note: 'fix' the tests by removing them? fuck you.]
;;   sed -e '/deftest pwent/inil' -i contrib/sb-posix/posix-tests.lisp
;;   sed -e '/deftest grent/inil' -i contrib/sb-posix/posix-tests.lisp
;;   sed -e '/deftest .*ent.non-existing/,+5d' -i contrib/sb-posix/posix-tests.lisp
;;   sed -e '/deftest \(pw\|gr\)ent/,+3d' -i contrib/sb-posix/posix-tests.lisp
;;   sed -e '5,$d' -i contrib/sb-bsd-sockets/tests.lisp
;;   sed -e '5,$d' -i contrib/sb-simple-streams/*test*.lisp
;;;
;;; [2] none of the following turn up anything promising in the first 10 results
;;;
;; (dolist (q '("WARNING! Some of the contrib modules did not build successfully or pass their self-tests. Failed contribs: sb-posix"
;;       "nixos sbcl issues"
;;       "nixos sbcl posix issues"
;;       "sbcl 1.2.5 posix linux"
;;       "sbcl posix test fail on nixos"
;;       "sbcl 1.2.5 posix linux tests fail"))
;;   (google q))
;;;
;;; [3] ...
;;;
;; 10:08 <gabriel_laddel> I'm working on a NixOS box I've been setting up as a
;;                        CL-only environment. Downloading iolib via quicklisp
;;                        currently throws an error, as the groveler can't
;;                        libfixposix. I installed libfixposix, restarted the
;;                        build and it still throws. I've no understanding of
;;                        g++ (the external process called by the iolib
;;                        groveler) and would like to maintain my innocence if
;;                        at all possible. Is anyone familiar with iolib & g++
;;                        and know
;; 10:08 <gabriel_laddel> s of a quick hack to point the groveler it at the
;;                        correct sources? Anything goes really - copying the
;;                        sources of libfixposix from A to B, monkey patching
;;                        iolib etc.
;; 10:09 <fe[nl]ix> gabriel_laddel: what do you mean you installed libfixposix ?
;; 10:11 <gabriel_laddel> fe[nl]ix: I downloaded it using the nixos package
;;                        manager. I should note that it 'just works' on ubuntu
;;                        when you do the ~same.
;; 10:12 <fe[nl]ix> gabriel_laddel: I don't think that iolib will work easily on
;;                  nixos
;; 10:12 <fe[nl]ix> or any cffi library, for that matter
;; 10:13 <gabriel_laddel> fe[nl]ix: care to explain why? I've no (blessedly)
;;                        experience with C/C++ toolchains.
;; 10:14 <fe[nl]ix> gabriel_laddel: AFAIK, nixos deals with multiple
;;                  installations of the same library by hard-coding the full
;;                  paths in the depending binaries
;; 10:14 <fe[nl]ix> using ld's rpath
;; 10:15 <fe[nl]ix> whereas CFFI basically uses dlopen() wuth just the library's
;;                  soname hoping that the linker will find it in some global
;;                  namespace

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4952
