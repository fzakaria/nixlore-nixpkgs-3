From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: imagemagick: remove gcc from resulting closure
Date: Wed, 09 Oct 2019 03:07:20 +0000
Message-ID: <70647.c539802692@nixpkgs.nixlore.dev>
In-Reply-To: <70647@nixpkgs.nixlore.dev>
References: <70647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70647#issuecomment-539802692
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gcc-lib is pretty normal to find in a closure. In fact, I'd be surprised to see any C/C++ project that doesn't have a runtime dependency on it.

```
$ nix path-info -rsh nixpkgs.imagemagick --system x86_64-linux | sort -hk2
/nix/store/rlscspv73x33aijbx8s6wsy1lr1gk2qi-libXau-1.0.9             	  24.0K
/nix/store/480sq5fsigwsfz7qrpm9w0p2sc49893n-libXdmcp-1.1.3           	  32.1K
/nix/store/61fhlvcspafs8iamyrc53hq07k5k2a6p-libSM-1.2.3              	  45.7K
/nix/store/z39757pg1gp5lgkxcn0yv6nv4lgmpnad-libffi-3.2.1             	  50.2K
/nix/store/nqwj96hwn7jd1m07gbahr8bh8blkx0k5-libXrender-0.9.10        	  54.0K
/nix/store/5dn03xfw3wimm78nfpg67p1zj1025sbc-bzip2-1.0.6.0.1          	  79.0K
/nix/store/kn9w6k46qmzrv3hgzs1csrrs3dcad7h6-attr-2.4.48              	  87.0K
/nix/store/nq4d278246jrdp6c4w0f45gwmw3cs7jd-fontconfig-2.12.6        	  90.8K
/nix/store/byp27sr447n8rahhg3m3k6h983an1s1l-libXext-1.3.4            	  94.7K
/nix/store/08al8hwj0hvqahb0yibslsmsvj50b1qz-acl-2.2.53               	 107.3K
/nix/store/a926hin8nqyjpqiinnwkwq31v53gbnql-libICE-1.0.9             	 115.6K
/nix/store/z90x5i80fv7vci788rf7b7gl1jp2684z-libXft-2.3.3             	 120.6K
/nix/store/62ar9xmrlcnlgmwgfi77xz6bq1180vhi-zlib-1.2.11              	 129.5K
/nix/store/fsmv0j7735m5dc9k61i3fqdsk3717vpy-fribidi-1.0.5            	 230.7K
/nix/store/6friwcmy1yck5jh7l2nrd1503igafqsg-libpng-apng-1.6.37       	 250.4K
/nix/store/y3bzv9p6k07d37779jzfg7qn64pc63hv-libcroco-0.6.13          	 292.8K
/nix/store/6zmz7z09wjr7yiivhnld95cfavm72cl1-expat-2.2.8              	 296.1K
/nix/store/dkwqj221hqr5map8ijqyvj6hzixp6q49-graphite2-1.3.6          	 300.7K
/nix/store/8ckmvpx61d7fm6gcm41ycrp2g884r9i3-fontconfig-2.12.6-lib    	 320.6K
/nix/store/yk8lp0x7sml42gaf9gfkr6cwx99glz7b-xz-5.2.4                 	 333.1K
/nix/store/i90hwajv08c0hxwc9gcyjyxfpcalqghq-giflib-5.2.1             	 396.4K
/nix/store/fh7miq0n763l5gs6bz7a1dsray4565jy-lcms2-2.9                	 418.0K
/nix/store/7yjvankj7vvi22i2maf4crvpri5563jn-pcre-8.43                	 486.0K
/nix/store/prznwfiknsphiv7mzb2p99ipd7j3xdxb-libtiff-4.0.10           	 554.8K
/nix/store/qy4vqv26n93azsczlkx08hgs0670y7kd-libselinux-2.9           	 578.4K
/nix/store/arviqfdzl5ag429l63dxfvj0r133zljl-ilmbase-2.3.0            	 613.4K
/nix/store/q0i7gzp8pw80zz16k6v8ljxwvr1sa8hw-dejavu-fonts-minimal-2.37	 740.1K
/nix/store/4fl608fn4wfijpwp9dyiq3jm94v5s1yn-pixman-0.38.4            	 781.2K
/nix/store/y933qz9gr5x92pjl77gf6lv1iw10954q-jasper-2.0.16            	 962.4K
/nix/store/fpf0kpcxvf7wrjb8svdc3r9ssxa1j9kn-libwebp-1.0.3            	   1.2M
/nix/store/8x0hdwnjpf8ybwzgj6vda3m6zzqz57g7-libxcb-1.13.1            	   1.3M
/nix/store/dbx2kr4dgnr93lqcgfw04r3f31qz4ywv-libde265-1.0.3           	   1.3M
/nix/store/p5b7r0s5v45xib8hi1zz3mfjhza3iypr-libjpeg-turbo-2.0.3      	   1.4M
/nix/store/afd21axnzky6r5zzgqab6j96xl0s9sk5-harfbuzz-2.6.1           	   1.5M
/nix/store/va2bjbwsrl45hfm4lbmw5bz5lan64jfd-pango-1.43.0             	   1.5M
/nix/store/0ni6d49nci8vpzxr7672qjwr6f5c5kc4-util-linux-2.33.2        	   1.6M
/nix/store/gqhx1l9nagdwpj1f9knaxhs3b4y94m9b-libXt-1.1.5              	   1.6M
/nix/store/lp41rnwppr5xhdxnwclak8vbx17alyvq-libxml2-2.9.9            	   1.6M
/nix/store/kx56d14p0qm2awn0qrqrv4rb8xdhvhpi-coreutils-8.31           	   1.7M
/nix/store/njxv5bs06kz1bszw9wgs9m3czmlbfmds-fftw-double-3.3.8        	   1.7M
/nix/store/2m6cabw0zja8q52yvrrsjgjbs18f6rmf-cairo-1.16.0             	   1.8M
/nix/store/v0dy9gcr12vf63lyq69nrpgzm3yz5wlz-freetype-2.10.1          	   1.9M
/nix/store/g8n1q2q4wh4fdig5phnb6i37al11h9w1-libglvnd-1.0.0           	   2.1M
/nix/store/zrw85qrfrl4yzyc9d2s7szkal8g65dva-openjpeg-2.3.1           	   2.3M
/nix/store/05glzjv94438kgwsn1rvf21r5ashnd7w-djvulibre-3.5.27         	   2.4M
/nix/store/zk9c3gyivv39jiq81a1jf21a2mqinral-libX11-1.6.8             	   2.7M
/nix/store/x64qkjfj4jqvrpfymjlywsr1kn8s93sy-gdk-pixbuf-2.38.1        	   3.0M
/nix/store/rm7fqjam1rj7g3djbihiik0yqjjf1s0q-openexr-2.3.0            	   3.3M
/nix/store/najvrr9mppdrgjh529l79w8px36wn58z-gcc-8.3.0-lib            	   5.5M
/nix/store/j9xdz0004405zq9pfcj52wy2s9bbmjpk-librsvg-2.44.15          	   7.4M
/nix/store/977qlqf3dz0lmmzcarjlglxy8l4bfsyb-imagemagick-6.9.9-34     	   7.7M
/nix/store/1x03xpmar13f46km2l9vfrqdnjrpazn7-glib-2.60.7              	  12.0M
/nix/store/6yaj6n8l925xxfbcd65gzqx3dz7idrnn-glibc-2.27               	  26.8M
```
