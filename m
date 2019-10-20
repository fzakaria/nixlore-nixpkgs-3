From: "jmillerpdt" <jmillerpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow: fix for bazel settings for intel mkl, dnnl
Date: Sun, 20 Oct 2019 04:05:32 +0000
Message-ID: <69454.c544218699@nixpkgs.nixlore.dev>
In-Reply-To: <69454@nixpkgs.nixlore.dev>
References: <69454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69454#issuecomment-544218699
X-GitHub-Login: jmillerpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I suppose tensorflow cannot work with MKL if numpy is built without?
> 
> I'm not sure.

You probably don't want to mix math libraries in your Python stack.  If MKL is used, it should be applied consistently.

> > And why would you build without MKL if numpy is built with already? Note one has to perform a rebuild anyway because the hash of numpy changes when enabling MKL.
> 
> Right, good point. So in that case this PR should be fine as-is, as soon as the dependency is merged.

I attempted to test the `enableCuda` branch, but it looks like the recent merge of Bazel 1.0 (#69252) now breaks tensorflow since that version of Bazel is known to be incompatible.

You reference this in the WIP PRs, but I think it affects even the master branch.
