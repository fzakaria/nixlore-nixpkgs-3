From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages dependency resolution is broken
Date: Mon, 07 Mar 2016 14:02:47 +0000
Message-ID: <12962.c193258283@nixpkgs.nixlore.dev>
In-Reply-To: <12962@nixpkgs.nixlore.dev>
References: <12962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12962#issuecomment-193258283
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When someone accesses magit from melpa-generated.nix and that package depends on magit-popup -- which exists in melpa-generated.nix, too -- then that version should be used to resolve the dependency

I have already explained why dependency resolution cannot work that way. I cannot do anything about Emacs' limitations.

You are right about one thing:

> not a version from some other package set

However, that is not what is going on here. There is no other package set. There is only one package set: `emacsPackagesNg`. It's true that this set is the union of packages from many sources, an evil necessitated by the fact that Emacs packages authors have no dependency discipline whatsoever. I see now it was a grave mistake to expose the hierarchical _origin_ of a set whose _nature_ is flat.

It sounds to me like you want multiple, distinct sets for MELPA, MELPA Stable, etc. Would that solve this issue for you?
