From: "clhodapp" <clhodapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The state of Emacs
Date: Tue, 09 Oct 2018 00:53:50 +0000
Message-ID: <11503.c428024365@nixpkgs.nixlore.dev>
In-Reply-To: <11503@nixpkgs.nixlore.dev>
References: <11503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11503#issuecomment-428024365
X-GitHub-Login: clhodapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel 
> This should not be a problem since we switch to using Melpa by default. (Melpa Stable is too old to really be useful.)

It's a problem in the sense that I, as a user, would expect `emacsPackagesNg.melpaStablePackages` to be a mostly-closed (maybe some dependency on GNU ELPA) set of packages based around MELPA Stable. It's quite possible that MELPA Stable itself is completely useless in general. I was actually just giving it a try for the first time so I don't know. It seems to me that the current setup for it in nixpkgs is broken by design, regardless, since it seems almost assured to generate brokenness and duplication on the load path & general nondeterminacy. No promises that I'll be technically able but I can maybe try my hand at fixing it or removing it. Would that be appreciated?

> This is a problem we share in common with all interpreters. To mitigate the issue, I have done my best to make it difficult to declare direct dependencies, but Nix of course makes that difficult.

Perhaps we're talking past each other, since at least _some_ direct dependency seems necessary to produce a working `emacs` install with packages at all and it's honestly not that hard to create one:
```
emacsWithPackages (epkgs:
  [
    epkgs.melpaStablePackages.ivy
  ]
)
```
