From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spidermonkey_52 doesn't cross compile
Date: Thu, 29 Nov 2018 00:00:15 +0000
Message-ID: <51134.c442653023@nixpkgs.nixlore.dev>
In-Reply-To: <51134@nixpkgs.nixlore.dev>
References: <51134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51134#issuecomment-442653023
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at
```ShellSession
$ cat $(nix-instantiate -E 'let t1 = import <nixpkgs> {}; in let pkgs = import <nixpkgs> { crossSystem = t1.lib.systems.examples.armv7l-hf-multiplatform // { system = "armv7l-linux"; }; }; in pkgs.spidermonkey_52') | indent
Derive ([("dev",
	  "/nix/store/wfws2nqq5vrcjxaxa4i227hq8axc24aw-spidermonkey-52.9.0-armv7l-unknown-linux-gnueabihf-dev",
	  "", ""), ("out",
		    "/nix/store/arnjjlpalaqrabwb6g5gz4qhi38bkrlg-spidermonkey-52.9.0-armv7l-unknown-linux-gnueabihf",
		    "", "")],
	[("/nix/store/03p6drczzfbrwmw1fyns6ivv29k0c3sx-perl-5.28.0.drv",
	  ["out"]),
	 ("/nix/store/2bkwlv3j63d4rsaz86ni87z3gg6r7amb-nspr-4.20-armv7l-unknown-linux-gnueabihf.drv",
	  ["dev"]),
	 ("/nix/store/4f0d8522wd2p4gwvg651qv3pk4pk6asr-pkg-config-0.29.2.drv",
	  ["out"]),
	 ("/nix/store/aarqym4rvviwpmhiy0l8x91qwqh2dv6c-firefox-52.9.0esr.source.tar.xz.drv",
	  ["out"]),
	 ("/nix/store/c138ri2w891963izlnmpsr4hz1vncxr5-stdenv-linux.drv",
	  ["out"]),
	 ("/nix/store/dgqxc1mx4hpyma16srwfdk580qbyw84n-python-2.7.15.drv",
	  ["out"]),
	 ("/nix/store/diclkjfwxx6lk26v4d21960j1qmbf6k9-zlib-1.2.11-armv7l-unknown-linux-gnueabihf.drv",
	  ["dev"]),
	 ("/nix/store/fd19dd52b1qgc1xy2kj373mwxkxi4dkh-mozjs52-disable-mozglue.patch.drv",
	  ["out"]),
	 ("/nix/store/mqggaqbm6vjr120yf5scpa53qw49rwq9-which-2.21.drv",
	  ["out"]),
	 ("/nix/store/plxz9z09l8gp0bvv52wrhjv67ifim975-readline-6.3p08-armv7l-unknown-linux-gnueabihf.drv",
	  ["dev"]),
	 ("/nix/store/pmpf0ypg8hlbxz0rf3lzq31h85p0zkcm-zip-3.0.drv",["out"]),
	 ("/nix/store/q3a7ckkwg1p1kw8xyz53hasfgjsp6yf9-python-2.7.15-armv7l-unknown-linux-gnueabihf.drv",
	  ["out"]),
	 ("/nix/store/qfhi53mcjirl4k7x6ahh0b7f4pnxxnlv-icu4c-59.1-armv7l-unknown-linux-gnueabihf.drv",
	  ["dev"]),
	 ("/nix/store/wlmr9cbm9zsn6bxx204zpxpbpwg7vxiq-bash-4.4-p23.drv",
	  ["out"]),
	 ("/nix/store/xxsyal223j47byx0zxchw7abqpkjiim8-autoconf-2.13.drv",
	  ["out"])],
	["/nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh"],
	"x86_64-linux",
	"/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash",
	["-e",
	 "/nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh"],
	[("NIX_CFLAGS_COMPILE",
	  "-fno-delete-null-pointer-checks -fno-strict-aliasing -fno-tree-vrp"),
	 ("buildInputs",
	  "/nix/store/r6sb9dswisqvc0yy4qs2rvv9ijlgv7am-readline-6.3p08-armv7l-unknown-linux-gnueabihf-dev /nix/store/dic4xv7fwrz9gycy5v6jr8gx4zkcan0b-icu4c-59.1-armv7l-unknown-linux-gnueabihf-dev /nix/store/lmkrm1l898kmqf728y298g884zns1kxv-zlib-1.2.11-armv7l-unknown-linux-gnueabihf-dev /nix/store/rd0y7ka4xa2r0rm6kkjmd0rwzm7cih0h-nspr-4.20-armv7l-unknown-linux-gnueabihf-dev"),
	 ("builder",
	  "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"),
	 ("cmakeFlags",
	  "-DCMAKE_SYSTEM_NAME=Linux -DCMAKE_SYSTEM_PROCESSOR=armv7l -DCMAKE_HOST_SYSTEM_NAME=Linux -DCMAKE_HOST_SYSTEM_PROCESSOR=x86_64"),
	 ("configureFlags",
	  "--with-system-nspr --with-system-zlib --with-system-icu --with-intl-api --enable-readline --enable-shared-js --build=x86_64-unknown-linux-gnu --host=armv7l-unknown-linux-gnueabihf"),
	 ("depsBuildBuild", ""), ("depsBuildBuildPropagated", ""),
	 ("depsBuildTarget", ""), ("depsBuildTargetPropagated", ""),
	 ("depsHostHost", ""), ("depsHostHostPropagated", ""),
	 ("depsTargetTarget", ""), ("depsTargetTargetPropagated", ""), ("dev",
									"/nix/store/wfws2nqq5vrcjxaxa4i227hq8axc24aw-spidermonkey-52.9.0-armv7l-unknown-linux-gnueabihf-dev"),
	 ("doCheck", ""), ("doInstallCheck", ""), ("enableParallelBuilding",
						   "1"),
	 ("enableParallelChecking", "1"), ("name",
					   "spidermonkey-52.9.0-armv7l-unknown-linux-gnueabihf"),
	 ("nativeBuildInputs",
	  "/nix/store/yjmybx3s76ndijlcjlqj1f9lnirc2gbv-autoconf-2.13 /nix/store/sbg7j9ghnhl3kiw5gck9khhr2wwd5y8f-pkg-config-0.29.2 /nix/store/0ingn8cwwnl84i374hcl6nafsm2c5m2p-perl-5.28.0 /nix/store/gdwjcjydlv4ji4bw8c09rd144rnhb61n-which-2.21 /nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15 /nix/store/6wbb28y86k69kyx0ikkaa7wq848jsrgg-zip-3.0"),
	 ("out",
	  "/nix/store/arnjjlpalaqrabwb6g5gz4qhi38bkrlg-spidermonkey-52.9.0-armv7l-unknown-linux-gnueabihf"),
	 ("outputs", "out dev"), ("patches",
				  "/nix/store/sygypj8py0wmg6rpjj0689fjcgbjflpr-mozjs52-disable-mozglue.patch"),
	 ("postInstall",
	  "moveToOutput bin/js52-config \"$dev\"\n# Nuke a static lib.\nrm $out/lib/libjs_static.ajs\n"),
	 ("preConfigure",
	  "export CXXFLAGS=\"-fpermissive\"\nexport LIBXUL_DIST=$out\nexport PYTHON=\"/nix/store/jg2bac7yy6c1x65fcilicwa85l0qv7ws-python-2.7.15-armv7l-unknown-linux-gnueabihf/bin/python2.7\"\nconfigureFlagsArray+=(\"--includedir=$dev/include\")\n\ncd js/src\n\nautoconf\n"),
	 ("propagatedBuildInputs", ""), ("propagatedNativeBuildInputs", ""),
	 ("setOutputFlags", ""), ("src",
				  "/nix/store/frbpzhpy3kd4ry3pdrlivk80xfyc5jhl-firefox-52.9.0esr.source.tar.xz"),
	 ("stdenv",
	  "/nix/store/xj38dq8xhfiz4g688gb1z2yzqs65kdz7-stdenv-linux"),
	 ("strictDeps", "1"), ("system", "x86_64-linux")])
```
it seems that

https://github.com/NixOS/nixpkgs/blob/2570da807715a9027c96a99c17ebc0f860894aaa/pkgs/development/interpreters/spidermonkey/52.nix#L37

points to a host python instead of the build one. We could probably be explicit `buildPackages.python2.interpreter` but I am not sure it is the correct way.
