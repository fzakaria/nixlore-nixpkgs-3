From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Backport Eclipse changes to release-15.09
Date: Tue, 26 Jan 2016 23:08:46 +0000
Message-ID: <12631.c175286900@nixpkgs.nixlore.dev>
In-Reply-To: <12631@nixpkgs.nixlore.dev>
References: <12631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12631#issuecomment-175286900
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I definitely think this is a good idea. Since Eclipse and the plugins don't get built by Hydra we are vulnerable to URL breakage. This is not a big problem for Eclipse itself and the core plugins such as JDT but I did have that problem with TestNG, for example and the 5b290be commit in this PR includes a fix that I hope will provide more URL stability.

The Scala plugin is another example where the file is updated in place so the hash may change without warning; in fact I just checked and the Scala hash in master differs from a fresh download :-( I'll make a PR for this new version.

So basically I happily support this PR because it is limited in scope (only affects Eclipse and Eclipse plugins) and will fix some issues that currently exist in stable Nixpkgs due to broken URLs.

Edit: Oh, and it fixed the overly eager evaluation in `eclipseWithPlugins`.
