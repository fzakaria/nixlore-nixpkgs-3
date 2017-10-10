From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildLuaPackage: set makeFlags directly instead of through preBuild
Date: Tue, 10 Oct 2017 12:47:27 +0000
Message-ID: <29954.r68266331@nixpkgs.nixlore.dev>
In-Reply-To: <29954@nixpkgs.nixlore.dev>
References: <29954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29954#pullrequestreview-68266331
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@vyp Thank you very much! Sorry for the delay, I'm on a two week vacation and don't have much time for computer activities.

> Perhaps the macOS build failure for cjson happens without this change as well.

hydra does not build cjson for darwin, so I'm going to assume that we are not breaking it.

> I renamed the name to `luachecc` temporarily to force it to build because otherwise it just shows the path to the previously built luacheck.

This can also be accomplished with the `--check` option.

> To do this I came up with the following simple shell script (I'm not sure if there's a better way?)

AFAIK classification of builds into those that were broker before the patch, broken after, or broken always, is not automated yet, and I hope to automate it.

Reviewed-by: orivej <orivej@users.noreply.github.com>
