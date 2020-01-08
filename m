From: "aantron" <aantron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lwt_ppx: use independent source from lwt
Date: Wed, 08 Jan 2020 03:12:46 +0000
Message-ID: <77182.c571872308@nixpkgs.nixlore.dev>
In-Reply-To: <77182@nixpkgs.nixlore.dev>
References: <77182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77182#issuecomment-571872308
X-GitHub-Login: aantron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason Lwt is a monorepo is because it was factored into several packages a couple years ago. Most of them were then moved to separate repos or deleted, but we chose to leave some of the more "core" packages in the repo. It's not necessarily a decision to favor a *monorepo* specifically.

Having independent tags for the two helper packages would introduce enough noise in the releases and tags list that I'd rather move them out to separate repos instead. As for shipping sources separately, I'd also rather separate the repos than use any tool for that. That is another thing that could go wrong during the release process, whereas shipping the repo snapshot guarantees that the code that is delivered is the same code that was tested during development. The helper packages are trivial in size compared to Lwt. On the other hand, for someone installing a helper package, Lwt will already be in cache, because the helper packages depend on Lwt. So, I don't (yet) see a benefit from doing this - it's only an extra complication.

What is the process of updating to new version of `lwt_ppx`? How do you find out that there is a new version? What do you do then? What do you edit, what does the diff look like?
