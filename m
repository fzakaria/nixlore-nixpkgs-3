From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improvements for declarative nixos containers
Date: Thu, 03 Jan 2019 14:22:50 +0000
Message-ID: <3021.c451156890@nixpkgs.nixlore.dev>
In-Reply-To: <3021@nixpkgs.nixlore.dev>
References: <3021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3021#issuecomment-451156890
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think most of the stuff that this PR introduces are now available already. Can we close this?

> - [ ] Use unique service units for each container rather than using   templates (`containers@xxx`) to work around reloading issues.

This we don't have yet, but interferes with imperative containers, and I'm not sure what the "Reloading" issues were. Perhaps we can create a new issue for this

> - [x] Fix triggering of switching to new container configuration when
>   the container's config has changed.

https://github.com/NixOS/nixpkgs/pull/28465

> - [x] Add new options: `macvlanInterface`, `macvlanAddress` and
>   `macvlanPrefixLength` to enable a macvlan interface within the
>   container (eth1).

https://github.com/NixOS/nixpkgs/pull/20935

> - [x] Do not force a veth pair to be created when `privateNetwork` is
>   true (Sometimes you just want to isolate the container).

> - [x] veth pairs are now created only when `localAddress` or `hostAddress`
>   are set.

These have both been fixed in: https://github.com/NixOS/nixpkgs/pull/49392 but still has some stuff to fix in https://github.com/NixOS/nixpkgs/issues/52417

> - [x] Add a `wantedBy` option so that you can control when the container
>   unit should be started (defaults to `multi-user.target`)

This seems to have been fixed in https://github.com/NixOS/nixpkgs/pull/48771
