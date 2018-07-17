From: "Mistuke" <Mistuke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Tue, 17 Jul 2018 19:12:33 +0000
Message-ID: <41340.c405695596@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-405695596
X-GitHub-Login: Mistuke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 Sorry I don't know the state of support for gold and lld, gold I wouldn't be terribly surprised if they didn't support it. I think lld might but couldn't find anything conclusive in the manual.

As to why it's a compile time check, I think a runtime check would be quite expensive to perform. Particularly on platforms where this is really required like windows. But realistically speaking... Someone just probably cut a corner here.. It could have been at least ast a configure time check, The same question was asked upstream in a different thread before with no answer.
