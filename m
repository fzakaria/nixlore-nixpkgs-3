From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin: cross compilation of glibc fails
Date: Thu, 05 Mar 2020 10:32:52 +0000
Message-ID: <80754.c595155243@nixpkgs.nixlore.dev>
In-Reply-To: <80754@nixpkgs.nixlore.dev>
References: <80754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80754#issuecomment-595155243
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I diagnose the problem correctly, only the Apple’s linker understands these flags, the GNU binutils do not. Do you think this is correct?
If so, wouldn’t it make more sense to add these linker flags to the `cctools-binutils-darwin-wrapper` package instead of `stdenv`?
