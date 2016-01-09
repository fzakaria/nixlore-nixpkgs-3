From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git-embed needs git as dependency
Date: Sat, 09 Jan 2016 14:25:10 +0000
Message-ID: <12229.c170243360@nixpkgs.nixlore.dev>
In-Reply-To: <12229@nixpkgs.nixlore.dev>
References: <12229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12229#issuecomment-170243360
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, our typical solution is to patch the package source from within the Nix expression to point at the specific git path the library should use. People either bundle patch files or just programmatically patch the source with `sed` or `substituteInPlace`.

Also note that the package claims to be deprecated in favor of `gitrev`.
