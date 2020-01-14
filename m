From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: prioritise coercedType in coercedTo
Date: Tue, 14 Jan 2020 18:46:39 +0000
Message-ID: <77691.c574316709@nixpkgs.nixlore.dev>
In-Reply-To: <77691@nixpkgs.nixlore.dev>
References: <77691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77691#issuecomment-574316709
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another reason why this change makes sense: Often `coercedTo` is used to have backwards compatibility with a more restrictive previous type (the left type) which gets converted to a submodule (the right type). The old behavior was that in case a value is of both types, the right one gets chosen. But this would make such a `coercedTo` change backwards incompatible. Not so with this PR which makes it choose the left one.
