From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix bash completion, halve build time
Date: Tue, 21 Aug 2018 10:30:36 +0000
Message-ID: <44097.c414628640@nixpkgs.nixlore.dev>
In-Reply-To: <44097@nixpkgs.nixlore.dev>
References: <44097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44097#issuecomment-414628640
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the pull request.

A diff between generated completion scripts shows me that it didn’t change, so moving from the `//scripts/bash_completion` target to calling the script directly seems to be correct (assuming the target does not introduce changes in the future).
This closes https://github.com/NixOS/nixpkgs/issues/43654.

It would have been awesome to ping the maintainers for a review before self-merging, please keep that in mind.

The long-term solution should be to change the build to a two-step setup, where first the bazel is built and a cache populated, then afterwards binaries and completion scripts are generated using that cache.
