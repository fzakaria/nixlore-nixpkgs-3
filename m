From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cnijfilter: add 3.80
Date: Sun, 28 Jul 2019 10:04:42 +0000
Message-ID: <65469.c515749735@nixpkgs.nixlore.dev>
In-Reply-To: <65469@nixpkgs.nixlore.dev>
References: <65469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65469#issuecomment-515749735
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I went through the checklist I noticed the binaries cnijnetprn and cnijnpr complained about `libcnnet.so` to be missing, I guess I have to copy that file over somewhere.

Debian has a rule such as:
```

debian/rules
158:    install -c -m 755 com/libs_bin${_arc}/libcnnet.so.* $(CURDIR)/debian/${COMMON_PKG}/usr/lib; \
```

It seems to be linked via via the LDFLAGS, but I guess that doesn't ensure it is part of the build.
```
cnijfilter-common.spec
174:    ./autogen.sh --prefix=%{_prefix} --enable-libpath=%{_libdir}/bjlib --enable-progpath=%{_bindir} LDFLAGS="-L../../com/libs_bin%{_arc}"
223:install -c -s -m 755 com/libs_bin%{_arc}/*.so.*     ${RPM_BUILD_ROOT}%{_libdir}

debian/rules
61:     cd ./backendnet; ./autogen.sh --prefix=/usr --enable-progpath=/usr/bin LDFLAGS="-L../../com/libs_bin${_arc}"
158:    install -c -m 755 com/libs_bin${_arc}/libcnnet.so.* $(CURDIR)/debian/${COMMON_PKG}/usr/lib; \

backendnet/lmonitor/Makefile.am
12:cnijnetprn_LDFLAGS = -L../../com/libs_bin@ARC@

maintenance/src/Makefile.am
44:maintenance_LDFLAGS = -L../../@CNCL_LIB_ID@/libs_bin@ARC@ -L../../com/libs_bin@ARC@

cngpijmon/cnijnpr/cnijnpr/Makefile.am
9:cnijnpr_LDFLAGS = -L../../../com/libs_bin@ARC@ -L../../../lgmon/src
```

I am not so familiar with this, but will have a look at how other packages do to copy lib files.

Perhaps something similar to what we do here already:
https://github.com/NixOS/nixpkgs/pull/65469/commits/e0d089765349640694facce71938446d3fee216a#diff-4f9351975837499628240d54687bbe59R106-R110
