From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make-derivation: install all outputs
Date: Sat, 28 Jul 2018 20:56:43 +0000
Message-ID: <44168.c408634399@nixpkgs.nixlore.dev>
In-Reply-To: <44168@nixpkgs.nixlore.dev>
References: <44168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44168#issuecomment-408634399
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This will regress closure sizes since now anything in systemPackages will install the dev outputs and other pointless stuff.

Doesn't systemPackages use ```pathsToLink``` though? I'd bet there is some increase in size but not a huge amount. We can definitely provide a global ```outputsToInstall``` in ```buildEnv``` that the NixOS environment can set to ```[ "out" ]```  or something else for this.

> As for having manpages installed by nix-env, I think nix-env should call into Nixpkgs buildEnv (or some new dedicated custom function) to decide what outputs to install. That way you could e.g. disable installation of manpages or info pages based on ~/.nixpkgs/.config.nix.

Yes, I think for most of us this would be the ideal solution. I still think we would want the default behavior of that function to be *install everything*. Most beginners to Nix will not understand multiple outputs, or pathsToLink, etc. They will just assume Nix(pkgs) does not provide info pages, man pages, headers, libraries, etc. I want to make sure we can still provide good support for the imperative package installation style, even if most NixOS/Nixpkgs core contributors are using something else.
