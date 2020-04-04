From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03]: python38Packages.uvloop: enable build
Date: Sat, 04 Apr 2020 14:32:34 +0000
Message-ID: <84224.c609037344@nixpkgs.nixlore.dev>
In-Reply-To: <84224@nixpkgs.nixlore.dev>
References: <84224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84224#issuecomment-609037344
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue is https://github.com/NixOS/nixpkgs/pull/80595, and this can't find the ``source/tests`` dir due to ``pythonImportsCheckHook``. Looking at the cwd in preCheck, in #84223 it's ``/build/source``, in #84224 (against 20.03) it's ``$out``. 

Thoughts on if I should amend this PR (e.g. add ``postPatch="export SRC_DIR=$(pwd)"`` then in preCheck ``cp -r $SRC_DIR/tests $TMP_DIR``)? Issue I see is that we'll have a conflict b/w ``master`` & ``release-20.03``. Or could pull that #80595 into this branch (at risk of making other breaking changes).
@jonringer @NixOS/nixos-release-managers
