From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt58: enable darwin compatibility
Date: Tue, 21 Mar 2017 07:30:22 +0000
Message-ID: <24139.rc107087838@nixpkgs.nixlore.dev>
In-Reply-To: <24139.rc107065532@nixpkgs.nixlore.dev>
References: <24139@nixpkgs.nixlore.dev> <24139.rc107065532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24139#discussion_r107087838
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.8/qtbase/default.nix b/pkgs/development/libraries/qt-5/5.8/qtbase/default.nix
> @@ -74,8 +78,27 @@ stdenv.mkDerivation {
> [...]
> +      sed -i 's/QMAKE_LFLAGS_RPATH      = -Wl,-rpath,/QMAKE_LFLAGS_RPATH      =/' ./mkspecs/common/mac.conf
> +      sed -i \
> +          -e 's|QMAKE_CXXFLAGS += -stdlib=libc++|QMAKE_CXXFLAGS += -stdlib=libc++ -I${libcxx}/include/c++/v1|' \
> +          -e 's|QMAKE_LFLAGS   += -stdlib=libc++|QMAKE_LFLAGS   += -stdlib=libc++ -L${libcxx}/lib|' \
> +          ./mkspecs/common/clang-mac.conf
> +     '';
> +     # Note on the above: \x27 is a way if including a single-quote
> +     # character in the sed string arguments.

Sure, i adopted for the start the sed-way, because of it was the natural regex-replace strategy. Does substituteInPlace know regex?
