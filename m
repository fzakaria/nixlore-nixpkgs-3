From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Feature/no more haskell libs
Date: Thu, 19 Jul 2018 16:41:30 +0000
Message-ID: <43713.c406340813@nixpkgs.nixlore.dev>
In-Reply-To: <43713@nixpkgs.nixlore.dev>
References: <43713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43713#issuecomment-406340813
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you be more specific, please? What exactly is broken about closePropagation?

It hasn't been updated with the new setup.sh. It's technically deprecated and I don't think anyone has changed it in 5+ years (https://github.com/NixOS/nixpkgs/commit/3fbd694d7df69747afbffbfcd6ccbd21544eae3d). It's possible that it will work for most cases - just we will need some changes for things introduced like depsTargetTargetPropagated, depsBuildBuildPropagated, depsBuildTargetPropagated, depsHostHostPropagated.
