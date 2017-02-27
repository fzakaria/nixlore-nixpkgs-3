From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove myEnvFun
Date: Mon, 27 Feb 2017 06:18:16 +0000
Message-ID: <18315.c282637523@nixpkgs.nixlore.dev>
In-Reply-To: <18315@nixpkgs.nixlore.dev>
References: <18315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18315#issuecomment-282637523
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use both `buildEnv` and `myEnvFun`.  The problem is that if I *install* a `buildEnv`, all of its dependencies become visible at user scope, meaning I can't install two buildEnvs with conflicting paths.  And if I don't install them, then they don't rebuild when I upgrade my environment, but only when I try to use them.

`myEnvFun` both keeps the dependencies built, and makes them accessible only when requested.

Now, if there were a way to provide a list that meant "always build these, but don't install them", then I could introduce the buildEnvs using nix-shell when needed.
