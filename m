From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pjsip: 2.7.2 -> 2.8
Date: Wed, 03 Oct 2018 11:39:33 +0000
Message-ID: <47735.c426605225@nixpkgs.nixlore.dev>
In-Reply-To: <47735@nixpkgs.nixlore.dev>
References: <47735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47735#issuecomment-426605225
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47735&attempt_id=bc415609-5c22-4e6c-a7e6-542da8f9bc3b)

Attempted: pjsip

Partial log (click to expand)
```
        sed -e "s/@PJ_VERSION@/2.8/" | \
        sed -e "s!@PJ_LDLIBS@!!" | \
        sed -e "s!@PJ_LDXXLIBS@!-lpjsua2-x86_64-unknown-linux-gnu -lstdc++ -lpjsua-x86_64-unknown-linux-gnu -lpjsip-ua-x86_64-unknown-linux-gnu -lpjsip-simple-x86_64-unknown-linux-gnu -lpjsip-x86_64-unknown-linux-gnu -lpjmedia-codec-x86_64-unknown-linux-gnu -lpjmedia-x86_64-unknown-linux-gnu -lpjmedia-videodev-x86_64-unknown-linux-gnu -lpjmedia-audiodev-x86_64-unknown-linux-gnu -lpjmedia-x86_64-unknown-linux-gnu -lpjnath-x86_64-unknown-linux-gnu -lpjlib-util-x86_64-unknown-linux-gnu  -lsrtp-x86_64-unknown-linux-gnu -lresample-x86_64-unknown-linux-gnu -lgsmcodec-x86_64-unknown-linux-gnu -lspeex-x86_64-unknown-linux-gnu -lilbccodec-x86_64-unknown-linux-gnu -lg7221codec-x86_64-unknown-linux-gnu -lyuv-x86_64-unknown-linux-gnu -lwebrtc-x86_64-unknown-linux-gnu  -lpj-x86_64-unknown-linux-gnu -lssl -lcrypto -L/lib -lm -lrt -lpthread  -lasound !" | \
        sed -e "s!@PJ_INSTALL_CFLAGS@!!" | \
        sed -e "s!@PJ_INSTALL_CXXFLAGS@!-g -O2 -I/nix/store/fiq7wrn00q3xazjfph3dn8ls9cqkvgw6-pjsip-2.8/include -DPJ_AUTOCONF=1 -I/include -O2 -DPJ_IS_BIG_ENDIAN=0 -DPJ_IS_LITTLE_ENDIAN=1!" > //nix/store/fiq7wrn00q3xazjfph3dn8ls9cqkvgw6-pjsip-2.8/lib/pkgconfig/libpjproject.pc
post-installation fixup
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fiq7wrn00q3xazjfph3dn8ls9cqkvgw6-pjsip-2.8/lib  /nix/store/fiq7wrn00q3xazjfph3dn8ls9cqkvgw6-pjsip-2.8/bin
patching script interpreter paths in /nix/store/fiq7wrn00q3xazjfph3dn8ls9cqkvgw6-pjsip-2.8
checking for references to /build in /nix/store/fiq7wrn00q3xazjfph3dn8ls9cqkvgw6-pjsip-2.8...
```
