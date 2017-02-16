From: "sellout" <sellout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs25Macport does not register as an OS X app on OS X
Date: Thu, 16 Feb 2017 23:57:43 +0000
Message-ID: <20514.c280504836@nixpkgs.nixlore.dev>
In-Reply-To: <20514@nixpkgs.nixlore.dev>
References: <20514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20514#issuecomment-280504836
X-GitHub-Login: sellout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I am perhaps seeing a different issue, but I’ll mention it here to see.

If I install emacs via `nix-env -i emacs25Macport`, it works fine. However, if I use `emacsWithPackages`, then I only get bin/ and share/ directories in `$out`. It looks like a bug in emacs/wrapper.nix that it only copies over those particular directories.
