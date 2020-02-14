From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add `types.secretPath`
Date: Fri, 14 Feb 2020 23:46:15 +0000
Message-ID: <78640.c586522076@nixpkgs.nixlore.dev>
In-Reply-To: <78640@nixpkgs.nixlore.dev>
References: <78640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78640#issuecomment-586522076
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm Not entirely sure what you're saying, but no that's not enough, because people can still pass `"${./path/to/secret}"`, which when used eventually is still imported into the store.

The goal with this is to prevent any secrets from accidentally ending up in the store. Unfortunately as I just discovered, there's a problem with Nix evaluation itself that prevents some safety for this, see https://github.com/NixOS/nix/issues/3358. Unfortunately I think this is a blocking issue for this PR.
