From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Per RFC45, remove all unquoted URLs
Date: Thu, 02 Apr 2020 19:10:40 +0000
Message-ID: <83909.c608050626@nixpkgs.nixlore.dev>
In-Reply-To: <83909@nixpkgs.nixlore.dev>
References: <83909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83909#issuecomment-608050626
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, I'm in favor of merging this provided we can get OfBorg down to 0 computed rebuilds.  @OmnipotentEntity you should be able to run this to tell you what's changing, once it's not in a conflicted state:

```
nix run -I nixpkgs=channel:nixos-unstable nixpkgs.nixpkgs-review -c nixpkgs-review pr 83909
```
If there are some packages that require a legitimate rebuild due to the quoting somehow, let's do those in their own PR and merge that first.  

---

Some extra context: a couple weeks ago, I updated the [nixpkgs-update](https://github.com/ryantm/nixpkgs-update) bot to start quoting homepage URLs when it updates. You can read more about that here: https://discourse.nixos.org/t/steps-towards-even-more-pr-automation/5634/11.  Here's an example of it doing its thing:

https://github.com/NixOS/nixpkgs/pull/83984

It always pings [RFC 45](https://github.com/NixOS/rfcs/pull/45) when it makes a change, so if you scroll to the bottom you can see it's updated hundreds of packages in the past couple weeks.  Over time this would, if left on its own, slowly take care of most of NixPkgs.

I was also planning on adding a PR validation to [OfBorg](https://github.com/NixOS/ofborg), so that it would remind PR contributors/maintainers and slowly ratchet in the change.  Even once we've done everything, I think that should still be in-place regardless to prevent backsliding.  I haven't gotten to that yet, but if you (or someone else) is interested in hacking on some Rust I think it'd be great contribution (pending agreement from @grahamc).
