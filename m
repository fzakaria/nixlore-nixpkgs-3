From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "st: copy config file in 'prePatch' instead of 'preBuild'"
Date: Wed, 22 Apr 2020 17:29:34 +0000
Message-ID: <85775.c617921182@nixpkgs.nixlore.dev>
In-Reply-To: <85775@nixpkgs.nixlore.dev>
References: <85775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85775#issuecomment-617921182
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When modifying files, either use `patches` or `postPatch`. `prePatch` can indeed be problematic because it can cause patches to fail to apply. `preBuild` may work but is not correct because patching is not meant to be done in that phase.
