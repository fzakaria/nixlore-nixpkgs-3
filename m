From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildBazelPackage: poison all the fixed output derivations
Date: Mon, 24 Feb 2020 14:50:55 +0000
Message-ID: <80953.c590358363@nixpkgs.nixlore.dev>
In-Reply-To: <80953@nixpkgs.nixlore.dev>
References: <80953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80953#issuecomment-590358363
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The risk here is that we update bazel, rebuild everything but are not longer able to actually reproduce the fixed output.

Does this mean that if you try to build it instead of fetching it from binary cache, the output hashes don’t match?



>     * We should verify that all the store paths that are being referenced from within the fixed output derivation are still valid. If they are not valid we should fail the build.

I’m assuming “hashes still valid” means that if you rebuild a fixed-output drv, it produces the specified output hash.

> If those do not match the build fails. This will avoid silently loosing the ability to reproduce the fixed output paths (in some cases).

So this is just a faster error path, because it disallows using a fixed-output package that was specified for a different bazel version?
