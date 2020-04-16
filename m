From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.25.1 -> 2.25.3 [security]
Date: Thu, 16 Apr 2020 00:14:40 +0000
Message-ID: <85277.c614342215@nixpkgs.nixlore.dev>
In-Reply-To: <85277@nixpkgs.nixlore.dev>
References: <85277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85277#issuecomment-614342215
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We need to decide whether stable should directly switch to 2.26.1 as well (backporting #85263) or whether this PR gets into release-19.09 and release-20.03, while #85263 goes into master.

`release-19.09` is currently on git 2.23.1, so if we want to be conservative, 2.23.2 would be the fixed version to be used there.

`release-20.03` is already on git 2.25.0, so the conservative fix would indeed be 2.25.1 there (backporting this very PR, #85277).

The non-conservative option is indeed to directly switch to 2.26.1 (backporting the other PR: #85263) for those release branches, too.
