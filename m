From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: move to finalAttrs and simplify overrideAttrs
Date: Mon, 28 Dec 2026 18:41:51 +0000
Message-ID: <604233.r6534847521@nixpkgs.nixlore.dev>
In-Reply-To: <604233@nixpkgs.nixlore.dev>
References: <604233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604233#pullrequestreview-6534847521
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Having `npmDepsHash` in top-level only to inherit it into the `frontend` felt really awkward at first, but looking at the alternatives, this does seem like the lesser evil and I do agree with your rationale.

And not inheriting every possible patch-related attribute like the currently unused `postPatch` seems fine too, since one can always chain this together and `.overrideAttrs` the `frontend` attribute.

Thanks!

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
