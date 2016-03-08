From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] backblaze-b2: merge wtih b2 and update to 0.4.4
Date: Tue, 08 Mar 2016 22:44:36 +0000
Message-ID: <13716.c194002647@nixpkgs.nixlore.dev>
In-Reply-To: <13716@nixpkgs.nixlore.dev>
References: <13716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13716#issuecomment-194002647
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Don't merge this until the following is resolved**

@peti this commit is about merging `b2` and `backblaze-b2`. Both are derivations for blackblaze's storage utility. `b2` will be removed in favor of its better named competitor. `hs-blake2` wrongly depends on `b2` as an extra library. I think the right one is this over [here](https://github.com/BLAKE2/libb2) which does already have a derivation called `libb2`. The package shouldn't build correctly at the moment removing `b2` will however completely break its evaluation. What needs to be done is overwrite `hs-blakes2`'s `extraLibraries` to use `pkgs.libb2`. Please let us know how to proceed with this matter.
