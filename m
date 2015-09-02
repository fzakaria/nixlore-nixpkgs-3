From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bash build failure on 15.09
Date: Wed, 02 Sep 2015 08:26:53 +0000
Message-ID: <9504.c136974984@nixpkgs.nixlore.dev>
In-Reply-To: <9504@nixpkgs.nixlore.dev>
References: <9504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9504#issuecomment-136974984
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I suspect it went like this:
1. build bash-for-bin -> {bin, doc}
2. nix-store --gc -> doc dies
3. build bash-for-doc -> install fails, because bin is already present

Now, why would something want bash-for-doc, don't ask me : -)
