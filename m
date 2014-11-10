From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-taffybar-ghc7.8.3-0.3.0-shared broken with glib-0.13.0.1
Date: Mon, 10 Nov 2014 02:17:46 +0000
Message-ID: <3556.c62332797@nixpkgs.nixlore.dev>
In-Reply-To: <3556@nixpkgs.nixlore.dev>
References: <3556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3556#issuecomment-62332797
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is the advantage of nix that you _can_ do that but it is not the policy of nixpkgs in general: there are things that do it if the demand is great enough. The problem with this approach is that we need to keep more and more old versions around to make sure everything still compiles. This is considerable maintainer effort (even more than now). So the general approach is to not hold up large updates because a couple of packages break in the process. From nixpkgs point of view, the package _is_ broken with the versions in nixpkgs even if it might compile and work perfectly fine with other versions. Therefore it is marked as broken. ‘broken’ doesn't mean that there are errors in source code or that package has bugs or whatever (although it can), it means there are problems with the package in nixpkgs and currently doesn't build or misbehaves.

But you can do this yourself if you want to: it is easy to put overrides in your ~/.nixpkgs/config.nix which do precisely that, keeping taffybar using the exact version of packages you want it to, regardless of what nixpkgs says.

The best way to mitigate this is to put yourself down in `meta.maintainers` of the packages you care about. You can then monitor your packages carefully and make sure they still build. Hopefully @peti can then cc the listed maintainer when/before/if he marks a package as broken in a wave of updates.

PS: I know exactly how to fix the reported bug and I still would not do it in nixpkgs. What tends to happen in reality is that updates are done and then we go on upstream issue tracker and ask them to update to latest versions of dependencies. This works well most of the time.

I note that to even see this breakage you'd have to either be on master or nixpkgs/nixos-unstable channels: if you want an environment where everything stays fairly constant and all packages still behave more-or-less the same after an update, a direct git checkout or a channel with ‘unstable’ in it is probably not a good choice! In the end on unstable you can expect a lot of quick updates but you should not be surprised if the updates happen fast enough for upstream to not be able to keep up.

Lastly, IIRC glib 0.12 was kept around as default for quite some time after 0.13 went on Hackage to give packages time to update.

I'm sure someone can correct me if I said anything wrong.
