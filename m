From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installShellFiles: init
Date: Mon, 19 Aug 2019 07:07:56 +0000
Message-ID: <65211.c522441881@nixpkgs.nixlore.dev>
In-Reply-To: <65211@nixpkgs.nixlore.dev>
References: <65211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65211#issuecomment-522441881
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had a look at __structuredAttrs, what a shame it breaks builders (but the future is bright).

What's hard about defining :
` zshCompletionFiles = [ "_exa=contrib/completions.zsh" ];`
(btw do we really need the `_exa` ? this could be deduced from pname ?)
Then the installPhase could natively install the completion (rather than a setupHook). 

It would allow myself or another to add some code later on for the nix-shell case.
