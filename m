From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.mailman has unresolved dependency on urllib3
Date: Tue, 04 Feb 2020 15:38:18 +0000
Message-ID: <79222.c581968544@nixpkgs.nixlore.dev>
In-Reply-To: <79222@nixpkgs.nixlore.dev>
References: <79222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79222#issuecomment-581968544
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `pkgs.mailman` binary fails because of missing dependencies:
>
> ~~~
> $ nix-shell --run "mailman --help" --packages mailman

I cannot reproduce this on e2867af1b24, which was master just before you
pushed your changes, for either mailman or mailman-web.  Perhaps you
tried to cherry-pick mailman things and didn't notice my earlier revert?
I'm going to revert ce6b241, since it doesn't appear to have been
necessary.
