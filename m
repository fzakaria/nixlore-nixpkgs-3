From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker.nix: Add options for named volumes and networks
Date: Sun, 21 Jul 2019 11:34:36 +0000
Message-ID: <64580.c513545926@nixpkgs.nixlore.dev>
In-Reply-To: <64580@nixpkgs.nixlore.dev>
References: <64580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64580#issuecomment-513545926
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is probably incompatible with imperative creation of volumes and networks.
>
> For compatibility, it's probably best to introduce something similar to `users.mutableUsers` so imperatively created volumes and networks aren't deleted unless mutability is explicitly disabled. If keeping track of which volumes and networks were created by nix is too much effort, it's possible to disable the volumes and networks options entirely when they're not explicitly enabled.

You can't delete used volumes either way. For example, `gitlab-runner`'s docker runner uses an implicit container that handles things like cache sharing and artifact upload. It defines a dynamic volume, which we can not delete because the container is always running when `gitlab-runner` is. We also can't add it to the set of declarative volumes, because it's not a named volume. This is actually the reason I added `|| true` to all the deletion incantations.

We *can* create a custom helper image, but that seems like three kinds of overkill to me, and just adds unnecessary maintenance burden.

Trying to make the Docker world deterministic is a bit of a fool's errand.

Perhaps the best idea here is to either call it `ensureVolumes` and `ensureNetwork`, or just drop this idea and put some `create volume foo` in a `preStart`.

I have some patches to `docker-containers.nix`, and there's something to be said about putting all this over there.

> > At least, turns out you can just use grep to do a set complement, which is nice.
>
> There's `comm` in `coreutils` which was made for set complements.

Yeah, I saw `comm` in some of the snippets. Would you say using `comm` is preferrable here? I didn't find `comm -23 <(A) <(B)` any more readable or intuitive than some magic `grep` incantation.
