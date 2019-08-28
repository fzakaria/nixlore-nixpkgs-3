From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 12.2.7 -> 14.2.1
Date: Wed, 28 Aug 2019 14:40:48 +0000
Message-ID: <65470.c525776524@nixpkgs.nixlore.dev>
In-Reply-To: <65470@nixpkgs.nixlore.dev>
References: <65470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65470#issuecomment-525776524
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I never managed to deploy a ceph node with this PR because systemd-242 (the version "locked" in, in the PR branch) not liking my epyc SoC.
I'm going to fiddle with that this weekend, to retrofit 239 and hope for the best.

I'm also a bit confused why the dashboard is still in the codebase and all. The dashboard present in the 11-12 releases was completely without auth and such but iirc the biggest change outside of breaking it out to its own package in 14.2.x is that they've fitted a much more comprehensive dashboard, with auth, acls and other bells and whistles.

Thus I would defer the decision to @johanot, because he have the version actually running. Tho it would be prudent to note the cherrypy problem as a heads up to those that actually use modules.

Edit:
It seems like the new dashboard in 14 actually has username/password as default according to [this](https://docs.ceph.com/docs/mimic/mgr/dashboard/)
