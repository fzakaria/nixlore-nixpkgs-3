From: "ottidmes" <ottidmes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: allow overriding lib
Date: Sat, 08 Dec 2018 20:00:26 +0000
Message-ID: <51109.c445485782@nixpkgs.nixlore.dev>
In-Reply-To: <51109@nixpkgs.nixlore.dev>
References: <51109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51109#issuecomment-445485782
X-GitHub-Login: ottidmes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was planning on writing a PR to extend lib myself when @Infinisil mentioned this PR. I experimented with making overlays for lib as we have for nixpkgs, which works, but like you mentioned they would have to be defined outside of your configuration, because most modules tend to include lib inside the scope at the top of the file (i.e. `with lib;`), causing recursion, just like `pkgs.lib` would.

I was using `<nixpkgs-lib-overlays>` and `~/.config/nixpkgs/lib/overlays{,.nix}`, but I was not particular happy with that approach. Seeing your approach made me realize that it indeed could just be simplified to just pointing to a custom lib. This would still leave open the option to implement that custom lib via overlays, but leave that option completely open to the implementer. I however do not like the coupling between NixOS and lib. For example, I also sometimes use just `with import <nixpkgs/lib>;`, which would then not have the custom lib. I like the suggestion made by @Infinisil instead, to use `<nixpkgs/lib>` itself to point to the custom lib if you so want to, but for it to work with any existing direct import of `nixpkgs/lib/default.nix`, I would suggest we change that file to check for `<nixpkgs/lib>` and use that if it does not refer to itself.

I have some other suggestions, but I better place them at the source code directly.
