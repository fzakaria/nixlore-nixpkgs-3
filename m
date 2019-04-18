From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam won't install - cannot download ... from any mirror
Date: Thu, 18 Apr 2019 18:56:53 +0000
Message-ID: <57254.c484641458@nixpkgs.nixlore.dev>
In-Reply-To: <57254@nixpkgs.nixlore.dev>
References: <57254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57254#issuecomment-484641458
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the solution is to basically rewrite `update-runtime.py` since there's apparently no way to get the list of packages for steam runtime environment anymore, besides building a closure of the following two metapackages: steamrt-legacy and steamrt-libs.
