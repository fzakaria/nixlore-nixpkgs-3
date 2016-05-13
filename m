From: "tdimiduk" <tdimiduk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: add misssing which dependency
Date: Fri, 13 May 2016 16:18:25 +0000
Message-ID: <15432.c219090349@nixpkgs.nixlore.dev>
In-Reply-To: <15432@nixpkgs.nixlore.dev>
References: <15432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15432#issuecomment-219090349
X-GitHub-Login: tdimiduk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird. When I was testing it seemed to work with that and not without it,
but I must have accidentally had some state persisting into the test that I
thought worked.

I can make that change, but I guess it is still up for discussion whether
we should switch away from using which entirely here?

On Fri, May 13, 2016 at 10:01 AM, Joachim Fasting notifications@github.com
wrote:

> @tdimiduk https://github.com/tdimiduk to elaborate on @FRidh
> https://github.com/FRidh's comment: simply adding which to the
> expression parameters does nothing. You either need to ensure that which
> ends up in the xonsh wrapper PATH (adding to propagatedBuildInputs may do
> this, I've not looked it up) or substitute calls to which in the source
> with ${which}/bin/which.
> 
> —
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/15432#issuecomment-219051368
