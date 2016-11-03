From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 7
Date: Thu, 03 Nov 2016 00:52:34 +0000
Message-ID: <20078.c258042820@nixpkgs.nixlore.dev>
In-Reply-To: <20078@nixpkgs.nixlore.dev>
References: <20078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20078#issuecomment-258042820
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat This is how far I got:
https://gist.github.com/NeQuissimus/9a01a2215fffba1ce789ca598486fa46

1) Changed the `fetchurl` to `fetchgit`
2) `nix-build` complains about a chain of things, which lead me back to `fetchurl/boot.nix`
3) Added a `, ...` argument to the function there "fixes" the issue
4) C build does not work; and I have no idea about C builds :)
