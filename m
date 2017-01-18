From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enhance gnupg experience on OS X
Date: Wed, 18 Jan 2017 13:39:59 +0000
Message-ID: <16286.c273477456@nixpkgs.nixlore.dev>
In-Reply-To: <16286@nixpkgs.nixlore.dev>
References: <16286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16286#issuecomment-273477456
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nixy You certainly have a valid point, but, technically, vanilla `pinentry` is an “external dependency” too. And, furthermore, it itself depends on `gtk2` which, arguably, is more alien to macOS than Xcode.

Unfortunately, at least in my opinion, vanilla `pinentry` provides a rather poor UX, and that is why I thought using `pinentry_mac` by default made sense. I believe, decisions on defaults should be made on the assumption that other components of the system work as expected and, while it is unfortunate that `pinentry_mac` somehow ended up in broken state, this is not expected and we should not optimise for this rather uncommon case.

But anyway, I am open to this discussion.
