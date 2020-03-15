From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Node2nix: switch to community-maintained fork
Date: Sun, 15 Mar 2020 21:25:48 +0000
Message-ID: <82228.c599266956@nixpkgs.nixlore.dev>
In-Reply-To: <82228@nixpkgs.nixlore.dev>
References: <82228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82228#issuecomment-599266956
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There has not yet been any communication, but I'll get back to this soon and we should probably have another discussion about it in another thread.

To make node2nix a true community project, I'd like to discuss a few things first, because there are a variety of reasons/choices why it was developed in the first place (e.g. things I have explained earlier) but also a few others, and I'm also deviating with many of my choices in comparison with most other language-specific Nix generators.

This also partially explains why there was a strong reason in the past to deliberately call it node2nix and not npm2nix. First, the idea was to replace the old npm2nix, but the two ended up co-existing for quite some time, because some of my choices were not acceptable to the majority at that time. 

Eventually, we still ended up using node2nix in Nixpkgs, because npm2nix became too problematic to handle cyclic dependencies, as more and more packages ended up having es5-ext in their dependency tree that relies on cyclic dependencies. It was not that I really want node2nix to become the new standard -- there was basically no alternative.

For me it is important that node2nix's original values are maintained and aligned, otherwise I could never have brought in a state that provides all the features that it currently supports. If these are clear, then I would not have any problems opening up the repository up, give people commit rights and transfer it to the community group, or some other place.

There may also still be strong reasons why it is still desired to have a community fork, a different tool, or a tool that shares parts with the node2nix implementation that is more suitable for the needs to manage NPM packages in Nixpkgs, that can be more progressively developed as well.

Anyway, my main goal now is to get all NPM stuff up to date in Nixpkgs and I'm already quite far with that. The master branch was successfully updated.

Furthermore, if people want to help me improving NPM integration even further, I have created the following issue: 

https://github.com/NixOS/nixpkgs/issues/82662

I think addressing the above issue is pretty important to keep the NPM packages in Nixpkgs maintainable. It's quite a bit of work, but really helpful.

I'm also working on a solution to considerably simplify `node-env.nix`. I think this file is now the biggest reason why things are hard and require many changes/tweaks/overrides. I can actually do this in a very interesting way that provides you all kinds of new possibilities. More about this later.
