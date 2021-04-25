From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recommend buildGoPackage instead of buildGoModule in the nixpkgs manual
Date: Sun, 25 Apr 2021 07:53:03 +0000
Message-ID: <84826.c826277141@nixpkgs.nixlore.dev>
In-Reply-To: <84826@nixpkgs.nixlore.dev>
References: <84826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84826#issuecomment-826277141
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh yes, I can indeed see that.
> 
> I was just wondering if a `bultins.fromGoMod` (akin to a `builtins.fromJson`) would have been a) conceptionally and b) "implememtationally" cheaper.
> 
> But I guess, I'd have had (once again) disregarded the implicit cost of reaching consensus about `builtins.fromGoMod` in that reasoning.

Nix releases cycles are too slow to rely on them for heavy builtins like that. It would take ages until we get fixes in case something changes in the go ecosystem.
