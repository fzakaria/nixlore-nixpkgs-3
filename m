From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-sandbox: A generic sandboxing module
Date: Tue, 01 Dec 2020 13:29:25 +0000
Message-ID: <87661.c736551764@nixpkgs.nixlore.dev>
In-Reply-To: <87661@nixpkgs.nixlore.dev>
References: <87661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87661#issuecomment-736551764
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, nice to see the conversation is back again. One thing to note is that this PR is a variation of the module we use in our downstream repository.
My idea was to make it more nixpkgiy by providing these sandbox levels. In our variant however we use these numbers differently.
Instead of denoting an amount of sandboxing where you choose the level you are interested in, they work like versions. When systemd adds more options, we can add more versions to the module and bump the sandboxing levels for each service on a one-by-one basis.
There are changes which shouldn't break too much but have a lot of side-effects (like `ProtectClock` breaking `pppd`).

The idea when we sandbox services downstream is to just set `sandbox = 2` (our current latest level) and undo the changes that break the service (like `PrivateUsers=false`).
Some day (when I am more motivated), every service will be migrated to at least 2, so we can merge level 1 into 2, while also making it impossible for 1 to be used in the future by removing it from the enum.
Maybe this approach is more fesible for nixpkgs as well. Also our module does a bit more stuff like enabling our custom AppArmor module, while this makes it a lot less painful to sandbox stuff, it is probably out of scope for now.

@aanderse One of the problems (and also opportunities) nixpkgs has over other distros is that we mostly ship our own unit files instead of relying on random `contrib/` units from upstream.
This allows us to roll out changes hardening the services, which may serve as a reference point for upstreaming these restrictions in the future ("We are running this for 2 years now, we doubt this will break for your users").
Also, if anything breaks for users, they are able to `mkForce` back the old values instead of having to wait for a backport or new release.
It's also good "PR" for nixpkgs to exceed the amount of security found on traditional systems which are using upstream units - it's a reason to give NixOS a try while also serving as a reference for other distros and upstream maintainers (like the AUR which can be used as a reference for "how to package X").
