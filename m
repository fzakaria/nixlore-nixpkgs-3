From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune: support for adding plugins
Date: Mon, 03 Aug 2020 14:25:43 +0000
Message-ID: <61385.c668052706@nixpkgs.nixlore.dev>
In-Reply-To: <61385@nixpkgs.nixlore.dev>
References: <61385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61385#issuecomment-668052706
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jcpetruzza Hi!  Yeah, I've noticed this also, after several weeks (or months?) of using it.

The problem is that there isn't a way to tell Kakoune to use a different runtime directory.  If there was, then the wrapper could easily symlink all the original runtime plus plugins into a new runtime, and wrap `kak` to use that runtime.

So, it could be done in two parts, I think:  A PR to kakoune to use `$KAK_RUNTIME`, if it exists, instead of the normal mode of finding the runtime, and then a PR to Nix to use it.   I think that's a pretty nice solution!

Want to try it?  If not, I'll put it on my to-do list, but I'm quite backlogged, so no telling when I will get to it.
