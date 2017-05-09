From: "javgh" <javgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go compiler is built using clang, but buildGoPackage function then uses gcc, which can clash
Date: Tue, 09 May 2017 09:26:00 +0000
Message-ID: <25626.c300110128@nixpkgs.nixlore.dev>
In-Reply-To: <25626@nixpkgs.nixlore.dev>
References: <25626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25626#issuecomment-300110128
X-GitHub-Login: javgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right, I'm not sure what made me think that clang is used, I jumped to some conclusions. Sorry for the misleading title, I'm just very confused now.

Can you successfully compile this file: https://raw.githubusercontent.com/golang/go/master/misc/cgo/errors/issue14669.go ?

When I do this within ``nixshell -p go gcc`` it fails, but when I use ``nixshell -p go clang`` it works. I guess that made me think that clang is the matching compiler. But why doesn't it work with the matching gcc compiler but does in fact work with, clang, a different compiler than used at build time?
