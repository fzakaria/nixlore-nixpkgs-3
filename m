From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Cross Compiling Haskell Packages] Split `Setup` into a separate derivation.
Date: Fri, 23 Mar 2018 09:36:36 +0000
Message-ID: <37691.c375594759@nixpkgs.nixlore.dev>
In-Reply-To: <37691@nixpkgs.nixlore.dev>
References: <37691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37691#issuecomment-375594759
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a workable approach would be to give the `haskell-modules/generic-builder.nix` a mode. Say we have two modes: Setup, Package. By default the mode is `Package`, but to run the `Setup` we depend on the expression with mode set to `Setup`. I'll try to experiment with this.
