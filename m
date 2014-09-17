From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Gnupg
Date: Wed, 17 Sep 2014 04:19:16 +0000
Message-ID: <4120.c55847165@nixpkgs.nixlore.dev>
In-Reply-To: <4120@nixpkgs.nixlore.dev>
References: <4120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4120#issuecomment-55847165
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

urkud's last activity was in June so you'll probably not be getting a review from him.

If my word is worth anything then it looks good to me but I have a couple of comments. I personally prefer explicit `useFoo` flags as it's much easier for the user to set `useFoo = false` than to hunt for the expression, figure out what's optional and pass null/specific packages through. I think that it might be worthwhile to either leave the `useFoo` as it is or document which dependencies are optional.

If `git.nix` doesn't build and nothing depends on it then just remove it.
