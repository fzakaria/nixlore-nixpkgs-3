From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elfutils-0.176 is broken on musl
Date: Sat, 14 Sep 2019 02:29:37 +0000
Message-ID: <68699.c531440519@nixpkgs.nixlore.dev>
In-Reply-To: <68699@nixpkgs.nixlore.dev>
References: <68699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68699#issuecomment-531440519
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah it’s not a priority to get working. At first I thought it was a regression but now I think it was from the `--enable-dwarf` flag added recently. We can always disable it when building with musl too. But we need libdw from elfutils to make it work, so can’t use Glibc here.
