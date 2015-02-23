From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix-shell error for go environment
Date: Mon, 23 Feb 2015 15:19:15 +0000
Message-ID: <6538.c75561296@nixpkgs.nixlore.dev>
In-Reply-To: <6538@nixpkgs.nixlore.dev>
References: <6538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6538#issuecomment-75561296
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I actually have a fix for this pending on my pure-darwin branch (not master, as I mostly don't use that). As far as I can tell, the issue is that the cgo build is disabled on darwin (it's slightly tricky to enable, but not too hard). Individual go packages that need it then try to be helpful and build cgo for you, but try to install it into the go location in the store, which at that point is read-only. The solution is just to build cgo as part of the go package.
