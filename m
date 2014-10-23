From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kde-frameworks-5.3.0 / plasma-5.0.2
Date: Thu, 23 Oct 2014 16:34:31 +0000
Message-ID: <4459.c60267857@nixpkgs.nixlore.dev>
In-Reply-To: <4459@nixpkgs.nixlore.dev>
References: <4459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4459#issuecomment-60267857
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They do, and that would work pretty well for `frameworks`. There's still the problem of guessing package names, but that's a configuration problem. The real problem is the state of `plasma`'s dependencies. In some places, it looks like upstream just assumes if you have one part of `frameworks`, you have it all. I realized I was solving the problems in the wrong order; I had some automatic dependencies, but it was still a pain to do manual overrides. I'm working on a new solution now that makes it much easier to deal with the one-off overrides. Then, I'll see how much automation I can add to that. I should have a new PR for `frameworks` by tomorrow and I can package `plasma` over the weekend. Those will be ready just in time for the first pre-release of `applications-14.11`.
