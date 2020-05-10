From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Rewrite python onboarding tutorials in manual
Date: Sun, 10 May 2020 16:22:53 +0000
Message-ID: <87450.rc422666826@nixpkgs.nixlore.dev>
In-Reply-To: <87450.rc422596683@nixpkgs.nixlore.dev>
References: <87450@nixpkgs.nixlore.dev> <87450.rc422596683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87450#discussion_r422666826
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -36,129 +36,202 @@ The Nix and NixOS manuals explain how packages are generally installed. In the
> [...]
> -  ];
> -}
> +Notice that this time it built a new python environment, which now includes
> +`requests`. This is just creating wrapper scripts that setup `NIX_PYTHONPATH`,
> +but re-using the actual modules themselves, so it's fast and efficient -- even
> +if we're adding "big" modules like `pytorch` or `tensorflow`.
> +
> +To find the names of python attributes, startup `nix repl .` in a Nixpkgs

That's really . . . unfortunate.  The `nix repl` is a much faster, nicer way of finding what the magic python attribute names are than the nixpkgs search on the web browser :(  

I'll remove it though.
