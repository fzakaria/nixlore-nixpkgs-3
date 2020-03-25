From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide get rid of go 1.12
Date: Wed, 25 Mar 2020 02:21:26 +0000
Message-ID: <83253.rc397572623@nixpkgs.nixlore.dev>
In-Reply-To: <83253.rc397061124@nixpkgs.nixlore.dev>
References: <83253@nixpkgs.nixlore.dev> <83253.rc397061124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83253#discussion_r397572623
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/consul/default.nix b/pkgs/servers/consul/default.nix
> @@ -1,30 +1,20 @@
> [...]
> -  # Note: Currently only release tags are supported, because they have the Consul UI
> -  # vendored. See
> -  #   https://github.com/NixOS/nixpkgs/pull/48714#issuecomment-433454834
> -  # If you want to use a non-release commit as `src`, you probably want to improve
> -  # this derivation so that it can build the UI's JavaScript from source.
> -  # See https://github.com/NixOS/nixpkgs/pull/49082 for something like that.
> -  # Or, if you want to patch something that doesn't touch the UI, you may want
> -  # to apply your changes as patches on top of a release commit.

> No idea, but in general this is universally true for all software.

That is not my experience -- for most projects the release tarballs are just snapshots of the actual repository, and it is very common for nix users to modify `src` in `overrideAttrs` with a newer version from git; consul is behaving particularly badly here, which is why I found this comment helpful.

> Also the linked PR doesn't have anything to do w/ consul - that's vault

The PR diff is about vault, but most nixpkgs maintainers discussion about the consul UI has been in that thread (search for `consul` on the page), that's why got linked.

> I don't think this is a big deal though, added the comments back.

Thanks!
