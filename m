From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python packageOverrides improvements
Date: Sat, 09 May 2020 14:02:25 +0000
Message-ID: <87388.c626180938@nixpkgs.nixlore.dev>
In-Reply-To: <87388@nixpkgs.nixlore.dev>
References: <87388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87388#issuecomment-626180938
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For `python3.pkgs: apply packageOverrides recursively`, this is why it
> is typically also needed to pass `self = python;` if I recall
> correctly.

Does my change then remove the need to do that?

> Regarding `python3: expose packageOverrides in passthru `, see also
> https://github.com/NixOS/nixpkgs/pull/67422. Another idea was to offer
> the contents of `python-packages.nix` as a top-level "overlay" so what
> you want to do here *could* apply also to the other Python sets.

Exposing packageOverrides is a nice simple change that makes multiple
overrides possible, if not pretty.  It doesn't stop us doing it better
later, but I don't have the capacity to do that now.
