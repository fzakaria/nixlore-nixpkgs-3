From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lsb_release useless on NixOS
Date: Thu, 23 Feb 2017 21:51:10 +0000
Message-ID: <22729.c282132784@nixpkgs.nixlore.dev>
In-Reply-To: <22729@nixpkgs.nixlore.dev>
References: <22729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22729#issuecomment-282132784
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we get consent on how to proceed until then?

We could try but then I'd recommend asking at #nixos, nix-dev or mentioning some devs. Also a quick reminder that branch-off is in 5 days (28. February).

>> We could also simply write our own version as well.

> Why? There are more important things to do. Just replace with the most official version and get it to work.

There are "always" more important things to do... (and I would even volunteer to write that version if necessary).
The question is whether it would help or not.

https://gist.github.com/skx/1f9e5240856c5976193a - An example for a simple Bash implementation (only 135 lines of code).

The advantage of writing our own version would be that we could introduce an additional "--hash|--revision" option which would make if compatible with `nixos-version`. And since `nixos-version` already exists as a Bash script inside the nixpkgs repo we could simply rewrite/extend it accordingly.

Also that way we could ignore the actual LSB stuff (I'm not aware of a discussion whether we want to follow the actual specification or not).

But there are obviously disadvantages as well.

> is there any advantage to not use the common path? some scripts may depend on that path or people just `cat` it

https://github.com/NixOS/nixpkgs/issues/22729#issuecomment-279415374

> When `lsb_release` works we can propose deleting `nixos-version` and just refer to it in the issue template and manual.

Especially deleting `nixos-version` would require a post to nix-dev and a note in the release notes. This could potentially break a lot of custom scripts which is why I'd try to avoid that. And we would have to properly replace all references (manual, modules, tests, the issue template, ... - `git grep nixos-version`).

Anyway imho it's already a bit too late for 17.3 but could we add a milestone for 17.9?
