From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xen: modular expression
Date: Sun, 05 Mar 2017 17:06:05 +0000
Message-ID: <23441.r25148523@nixpkgs.nixlore.dev>
In-Reply-To: <23441@nixpkgs.nixlore.dev>
References: <23441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23441#pullrequestreview-25148523
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fairly :thumbsdown: on having the three split-out versions, here
are my reasons:

Overall, as the defacto maintainer of Xen (despite not being a user)
I'm not really excited about having 3 variations of Xen packaged.
Remaining as close as possible to upstream makes my life easier.

Looking at the `longDescriptions` of the three variations, I don't see
good technical justifications for having three versions, other than
build time and space saving. These seems to be fairly weak arguments:

1. Typical VM usage involves lots of wasted space as each VM has
   plenty of its own overhead.
2. Typical users will be receiving a packaged Xen from the upstream
   cache, eliminating build time.
3. Users that don't use the upstream cache are going to be spending
   plenty of time compiling, that a reduction in Xen isn't going to be
   a sizable improvement.
4. Having three will be an _increase_ in resource utilization for
   Hydra, and more personally impactful, a much greater increase in
   time required to test when I apply patches to Xen.
   
Indeed, the `-slim` variation even calls out that its parts may get
out of sync. I don't know what that means or how to fix it, but it
doesn't seem like a good scenario.

This makes me wonder why someone would want to make these changes in
the first place, and wonder if the additional code complexity is worth
the configurability.

If there are more compelling and specific reasons to have the
configurability, I could be convinced that it is worth it.

If there are more compelling and specific reasons to have variations
provided by Nixpkgs, I could be convinced it is worth that, too.

I wouldn't mind these changes so much, but current Xen maintenance
typically falls to me. Having additional configurability makes it
harder to know if my changes are breaking something, and named
variations adds an implicit signal that this configuration is a
supported.
