From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: refactor (fx, clenup, description, cosmetics, add maintainer)
Date: Sat, 21 Apr 2018 10:20:10 +0000
Message-ID: <39117.c383283434@nixpkgs.nixlore.dev>
In-Reply-To: <39117@nixpkgs.nixlore.dev>
References: <39117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39117#issuecomment-383283434
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is for the later PRs.

Everything gradually.
I just waiting on this merge.

Ok, long story.

`1.0.7` works from GitHub.

In `1.1.0` they changed the versioning model. Now they include different versions of different things for project. That makes manual patching, as was done in an old package, that I removed, - it makes manual patching a very cumbersome model.

And now, with `1.1.0` - distribution package build needs to take info from GitHub meta by itself during config/build.
Or build from URL that has versioning info with it in `version.txt` file.

Upstream wants that we used their-own bundle of libraries they distribute with sources, Windows-like. And that requirement is contrary to how we do things here.

`1.1.0` falls during build in Nix with C++ error. And it has nothing to do with versioning. It stumbles on undefined variables in C++ code.

I created a new bugreport there on HB, where I talk about this code-library issue in C++.
And I am negotiating with them.
I am preparing package until we solve that in upstream.

HandBrake team does everything in their-own way, and most distributions AFAIK got softly banned from upstream support.

It is a pretty thin margin to collaborate with them.
