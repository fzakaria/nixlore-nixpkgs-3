From: "Zebradil" <Zebradil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A nix-shell with awscli and Keras results in awscli not working (reporting a SyntaxError on command invocation)
Date: Mon, 27 May 2019 15:23:57 +0000
Message-ID: <42903.c496246341@nixpkgs.nixlore.dev>
In-Reply-To: <42903@nixpkgs.nixlore.dev>
References: <42903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42903#issuecomment-496246341
X-GitHub-Login: Zebradil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue after installing it alone: `nix-env -i awscli`.
It turned out that I had `PYTHONPATH` set (and it was pointing to a site-packages dir for python3).
