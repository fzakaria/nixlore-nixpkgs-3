From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: Retain updmap.cfg
Date: Thu, 25 Apr 2019 08:28:37 +0000
Message-ID: <58220.c486570947@nixpkgs.nixlore.dev>
In-Reply-To: <58220@nixpkgs.nixlore.dev>
References: <58220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58220#issuecomment-486570947
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure what you mean "pre-generated maps" that we ship. If you use

texLive.combine {
  <yourpackageselection>
}

then you might get a different updmap in your derivation depending on the fonts you put into your package selection. So there isn't really a "standard", other than maybe the standard derivations that we provide with texlive.scheme-{minimal|basic|medium|tetex|....}.

Also I looked at the updmap.cfg in the texlive.tetex.pkgs derivation and it's pretty complete. Is there something special about this updmap.cfg? I could look into all updmap.cfg that might exist in all the tex packages (around 8000), but that rests on the hypothesis that "updmap.cfg --syncwithtrees" does the wrong thing somehow with one of those updmap.cfg. I do believe that updmap.cfg --syncwithtrees always is the right thing.
