From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-generate-from-cpan: large refactor
Date: Thu, 19 Nov 2015 21:26:10 +0000
Message-ID: <10768.c158202686@nixpkgs.nixlore.dev>
In-Reply-To: <10768@nixpkgs.nixlore.dev>
References: <10768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10768#issuecomment-158202686
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spwhitt, that's neat. But is it possible to refer to such attributes directly or must it be done through the `self` variable? For example, if we have `"if" = buildPerlPackage { … }` and another package refers to it then I think it'll need `propagatedBuildInputs = [ self."if" ]` or is there some more straight-forward way?

In any case, it wouldn't be difficult to make this happen in the script but is there any particular benefit to it compared to simply appending `_` to the attribute name?
