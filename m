From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Sage on nixos
Date: Thu, 28 Jun 2018 19:55:18 +0000
Message-ID: <39981.c401153829@nixpkgs.nixlore.dev>
In-Reply-To: <39981@nixpkgs.nixlore.dev>
References: <39981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39981#issuecomment-401153829
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh thank you for your review, I know it is asking a lot to review such a big PR. I agree with all your comments and fixed the issues.

> On a sidenote, considering you're using Python here a lot, and in various ways (packages, envs, ...) I am interested in knowing how you experienced the tooling. Any issues? Thinks you like to see different? Perhaps better to discuss is in another thread though.

Some things took a while to figure out (especially the problem that makes the empty env necessary as described above). Overall I'm pretty happy though and much prefer the "hand-curated" approach to the completely auto-generated package sets.

In the beginning I used to just set `PYTHONPATH` manually, but the performance of that is atrocious (adding around a full second to startup time). So I'm glad that python envs exist.

Minor nitpicks/questsions:

- Its a bit irritating that some conventions are a tiny bit different than the rest of nixpkgs. Close enough to confuse, but not the same. `pname`, just using `python.pkgs` instead of passing everything explicitly as arguments and `overridePythonAttrs` come to mind. I kind of prefer the way things are done in python, but it does hurt consistency a bit.

- I don't quite understand why you do batch updates. Is there any practical reason for it? Why not handle python package updates like updates for any other package? For example the recent batch broke a few things for me and it is a bit hard to find the cause when everything is batched. Of course nobody can reasonably expect you to test every single update. So why not let the regular update bot create the updates and rely on the community to test and merge them?

- I don't understand why pypi (with `fetchFromPypi`) seems to be the preferred source for packages. Wouldn't it be preferrable to pull things directly from source control if available? That cuts out the middle-man and makes it easier to quickly test with an unreleased version.

All in all I'm very happy with it, thank you for maintaining :)
