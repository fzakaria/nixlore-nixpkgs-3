From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: quoted urls for RFC45, only the rebuilds
Date: Thu, 02 Apr 2020 23:06:29 +0000
Message-ID: <84130.c608136989@nixpkgs.nixlore.dev>
In-Reply-To: <84130@nixpkgs.nixlore.dev>
References: <84130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84130#issuecomment-608136989
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c `ihaskell`'s derivation's original behavior is buggy, and that behavior was exposed by an automatic tool written by @Infinisil  to take care of this problem.  The URL detected is `PATH:+` and this is because the `\${}` does not prevent nix from attempting to evaluate `PATH:+':'` as a nix expression.  Of course, this is unintended. The `\` was intended to prevent this from being evaluated.  But `\` doesn't work inside of `''` quoted strings.  So this change is to fix that bug.
