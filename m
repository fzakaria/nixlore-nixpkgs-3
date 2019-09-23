From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: init at 1.6.3
Date: Mon, 23 Sep 2019 08:06:06 +0000
Message-ID: <67187.c533998176@nixpkgs.nixlore.dev>
In-Reply-To: <67187@nixpkgs.nixlore.dev>
References: <67187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67187#issuecomment-533998176
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we look at just the consolidation errors. These appear to be failing because there is a check on a number. Specifically: `CHECK( a[i] == c_a[i] )`. Notice that they are all variations of `-2147483648 == XXX`. Now `-2147483648` is a full 32 bit of `11111111111111111111111111111111`. Maybe this some sort of bitwise or type error?

Cosmic bitflips? Unlikely. There does seem to be a pattern to these errors.

@ihnorton I also use Ryzen 7 CPUs.
