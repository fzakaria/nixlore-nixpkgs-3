From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build simple Go program that makes use of C bindings
Date: Mon, 22 May 2017 02:03:57 +0000
Message-ID: <25959.c302981794@nixpkgs.nixlore.dev>
In-Reply-To: <25959@nixpkgs.nixlore.dev>
References: <25959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25959#issuecomment-302981794
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this has to do with how Go handles GOROOT. It expects to be able to write to $GOROOT even though it's a read-only path. Could you try the buildCommand in go-ethereum:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/altcoins/go-ethereum.nix#L18-L21
