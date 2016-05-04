From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: support autojump in zsh
Date: Wed, 04 May 2016 09:14:52 +0000
Message-ID: <3239.c216806155@nixpkgs.nixlore.dev>
In-Reply-To: <3239@nixpkgs.nixlore.dev>
References: <3239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3239#issuecomment-216806155
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the best approach would be to generate an `autojump-share` script that returns the path to `"$out/share/autojump"`. Then it would work in the cases where it's installed in a random profile too. As long as it's on the PATH you can use `source "$(autojump-share)/autojump.sh"`
