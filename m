From: "seb314" <seb314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jamulus: init at 3.5.3
Date: Mon, 18 May 2020 21:19:29 +0000
Message-ID: <87914.rc426899024@nixpkgs.nixlore.dev>
In-Reply-To: <87914.rc426266039@nixpkgs.nixlore.dev>
References: <87914@nixpkgs.nixlore.dev> <87914.rc426266039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87914#discussion_r426899024
X-GitHub-Login: seb314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jamulus/default.nix b/pkgs/applications/audio/jamulus/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  buildPhase = ''
> +    make clean
> +    make
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin

tried a couple of variants to make this install method (with patched Jamulus.pro instead of custom installPhase) work... 
setting 
`INSTALLS += target\ntarget.path = $out/bin`
results in the binary being installed to `.../source/ut/bin`, using braces like
`INSTALLS += target\ntarget.path = $(out)/bin`
installs to `.../source//nix/store/grqwx7liy5840kw6fpg9aph2fmd055kk-jamulus-3.5.3/bin/Jamulus` (so in this cases the expansion works the way I'd expect according to the qmake [docs](https://doc.qt.io/qt-5/qmake-language.html#variable-expansion) but apparently qmake doesn't treat it as an abspath... However, in case of `target.path = /tmp/myabspath` the path *is* treated as absolute
