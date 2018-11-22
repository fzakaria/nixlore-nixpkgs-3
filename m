From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs: introduce `package-list.nix` and `trivialPackages` stage
Date: Thu, 22 Nov 2018 11:51:11 +0000
Message-ID: <50643.c441006585@nixpkgs.nixlore.dev>
In-Reply-To: <50643@nixpkgs.nixlore.dev>
References: <50643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50643#issuecomment-441006585
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re: re-importing:

I expect that `all-packages.nix` will stay in some form even if the current PR is adopted, so a full simplification won't happen.

I am not sure that the extra caching will be noticeable — I would expect that looking up any attribute name in the resulting attrset should end up with the same outcome as evaluation of the current `all-packages.nix`; the `mapAttrs` will need to be evaluated enough to have the list of names.

Re: pinning: replacing a single argument name in a package is a simpler operation that doing something about two related ones.
