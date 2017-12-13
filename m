From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build Go binaries with CGO disabled
Date: Wed, 13 Dec 2017 11:48:19 +0000
Message-ID: <32617.c351368755@nixpkgs.nixlore.dev>
In-Reply-To: <32617@nixpkgs.nixlore.dev>
References: <32617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32617#issuecomment-351368755
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Go packaging was made with the expectation that each library is a separate Nix derivation, and has not been updated after only self contained Go packages were left. (`go install` would have prevented recompilation of the source.) AFAIK you can work around that with:
```
preBuild = ''
  buildFlagsArray+=(-pkgdir "$TMPDIR")
''
```
