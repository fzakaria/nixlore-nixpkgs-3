From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elixir: 1.7.0 -> 1.7.2
Date: Mon, 06 Aug 2018 10:15:35 +0000
Message-ID: <44534.c410659854@nixpkgs.nixlore.dev>
In-Reply-To: <44534@nixpkgs.nixlore.dev>
References: <44534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44534#issuecomment-410659854
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44534&attempt_id=b7f83acc-bfbc-4e2f-a2a0-787e6303acd8)

Attempted: elixir

Partial log (click to expand)
```
date=`date +"%B %e, %Y"`; \
specs_file=`pwd`/../specs/specs_glu.xml; \
xsltproc --output "../man3/glu.3" --stringparam company "Ericsson AB" --stringparam docgen "/build/source/bootstrap/lib/erl_docgen" --stringparam gendate "$date" --stringparam appname "wx" --stringparam appver "1.8" --stringparam specs_file "$specs_file" --xinclude -path /build/source/bootstrap/lib/erl_docgen/priv/dtd  -path /build/source/bootstrap/lib/erl_docgen/priv/dtd_man_entities /build/source/bootstrap/lib/erl_docgen/priv/xsl/db_man.xsl glu.xml
date=`date +"%B %e, %Y"`; \
specs_file=`pwd`/../specs/specs_gl.xml; \
xsltproc --output "../man3/gl.3" --stringparam company "Ericsson AB" --stringparam docgen "/build/source/bootstrap/lib/erl_docgen" --stringparam gendate "$date" --stringparam appname "wx" --stringparam appver "1.8" --stringparam specs_file "$specs_file" --xinclude -path /build/source/bootstrap/lib/erl_docgen/priv/dtd  -path /build/source/bootstrap/lib/erl_docgen/priv/dtd_man_entities /build/source/bootstrap/lib/erl_docgen/priv/xsl/db_man.xsl gl.xml
building of '/nix/store/k93s0zpgkzvdviwa9g0457sg148jjl9y-erlang-19.3.6.6.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/cdfvqp3hlbh5g4pzh5wzrr2vc1cs9gp0-rebar-2.5.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dby33r0yd6p63fxlp0w3s2kr25y7shcj-elixir-1.6.5.drv': 2 dependencies couldn't be built
error: build of '/nix/store/dby33r0yd6p63fxlp0w3s2kr25y7shcj-elixir-1.6.5.drv' failed
```
