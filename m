From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bump bundler-head to 1.8.9
Date: Wed, 24 Feb 2016 04:07:12 +0000
Message-ID: <12787.c188054883@nixpkgs.nixlore.dev>
In-Reply-To: <12787@nixpkgs.nixlore.dev>
References: <12787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12787#issuecomment-188054883
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I explained why in https://github.com/NixOS/nixpkgs/issues/12785

> To fight the non-deterministic fetchgit, I propose replacing bundler/bundler@a2343c9 with the latest minor release of the oldest major release containing the commit, which is v1.8.9.

It might have been the case back then, to create bundler-head tracking a commit that we need, that has not been released. When that commit is released, bundler-head should be replaced with the release so that we are back to a normal release. This PR just finishes that missing step.

The only reason I see not to do that is backward compatibility. However, because this is broken (non-deterministic hashes causing builds to fail), I'm pretty sure no one can use it, and so it's not actually a backward compatibility problem.
