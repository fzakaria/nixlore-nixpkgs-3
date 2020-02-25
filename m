From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildBazelPackage: poison all the fixed output derivations
Date: Tue, 25 Feb 2020 11:40:17 +0000
Message-ID: <80953.c590825264@nixpkgs.nixlore.dev>
In-Reply-To: <80953@nixpkgs.nixlore.dev>
References: <80953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80953#issuecomment-590825264
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, that makes sense, thanks for the context. I believe https://docs.bazel.build/versions/2.0.0/command-line-reference.html#flag--repository_cache might be helpful here: the fixed output derivation currently contains all the external repositories, which contain a lot of files that aren't downloaded. That's why there's so much work the derivations that use `buildBazelPackage` have to do to delete directories from it. The repository cache on the other hand only contains downloaded files, and should be compatible across versions of both bazel and its dependencies. We can then point bazel to the repository cache we create in the fixed output derivation, and it should be able to recreate all of the external repositories without hitting the network (assuming all the repository rules use methods that support the repository cache to download files, for example that won't work for bazel projects that use `rules_docker`, since that has its own caching mechanism). See https://bazel.build/designs/2016/09/30/repository-cache.html for the design of it.

That should behave much more like we expect fixed output derivations to behave.

To be clear I'm not suggesting this be done instead of this PR, I understand this PR is also helpful in the short term and I don't mean to block it, just suggesting how this could be made better going forward.
