From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: poor man's nix-option via package argument names
Date: Thu, 03 Mar 2016 18:52:01 +0000
Message-ID: <13132.c191911192@nixpkgs.nixlore.dev>
In-Reply-To: <13132@nixpkgs.nixlore.dev>
References: <13132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13132#issuecomment-191911192
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! FWIW I spent some time trying to do this. My idea was to extract needed variables from a closure of `override` function (from `makeOverridable`). Alas, I haven't found a way in Nix API to find a specific variable by its name in closure -- it seems that names are tossed away during parsing and replaced by pointer into the context-global symbol table, into which I cannot peek. That said, I spent maybe hour or two looking into this being a complete novice w.r.t. Nix codebase, so I bet it's me who overlooked something.
