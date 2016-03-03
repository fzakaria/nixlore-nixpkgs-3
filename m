From: "trane" <trane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make scala versions explicit
Date: Thu, 03 Mar 2016 18:45:34 +0000
Message-ID: <13622.c191909277@nixpkgs.nixlore.dev>
In-Reply-To: <13622@nixpkgs.nixlore.dev>
References: <13622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13622#issuecomment-191909277
X-GitHub-Login: trane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm absolutely if channels aren't the same between environments then you aren't testing the same thing - the per-project shell.nix is a much better example of the issue.

To go further with your comment about channels, by making minor versions explicit, we are able to let the rest of the nixpkgs ecosystem move as it will while maintaining specific packages at the version we intend them to be.

As an alternative example: TravisCI allows me to give the exact version to test again for backward compatibility purposes (even between x.y.z releases). I cannot do a similar thing with builders I provision with nix without maintaining my own internal nix channels.

I appreciate the desire to limit the number of packages that get built and the ease at staying with the most current Scala stable. But, I think there is enough precedent in other packages (Haskell, Erlang) to allow for control at the tiny version level - especially since this doesn't break existing code or usage expectations.
