From: "ihnorton" <ihnorton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: init at 1.6.3
Date: Fri, 27 Sep 2019 18:33:04 +0000
Message-ID: <67187.c536051306@nixpkgs.nixlore.dev>
In-Reply-To: <67187@nixpkgs.nixlore.dev>
References: <67187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67187#issuecomment-536051306
X-GitHub-Login: ihnorton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, one  additional thought. By default, TileDB uses Intel TBB for parallelism. It may be worth testing with TBB disabled by adding `cmakeFlags = [ "-DTILEDB_TBB=OFF" ];` to the build expression.
