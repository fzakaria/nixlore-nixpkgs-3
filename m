From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross compilation: xxx-config binaries
Date: Wed, 28 Nov 2018 17:51:50 +0000
Message-ID: <51176.c442541640@nixpkgs.nixlore.dev>
In-Reply-To: <51176@nixpkgs.nixlore.dev>
References: <51176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51176#issuecomment-442541640
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most packages that have ```-config``` binaries aren't really thinking about how it works with cross compilation. The best way to do this is avoid the binary altogether and use pkgconfig. Many projects have moved to this but some still rely on ```-config``` binaries.

But, there's not really a lot Nixpkgs can do here. This is the one case where you want to run the cross-built version. So you should just use:

```${pkgsCross.aarch64-multiplatform.pcre.dev}/bin/pcre-config```
