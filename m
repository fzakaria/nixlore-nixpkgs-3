From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_fetchurl:_don=E2=80=99t_run_=E2=80=98postFetch?= =?utf-8?q?=E2=80=99_on_hashed-mirrors?=
Date: Thu, 16 Apr 2020 21:57:45 +0000
Message-ID: <85410.r395028251@nixpkgs.nixlore.dev>
In-Reply-To: <85410@nixpkgs.nixlore.dev>
References: <85410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85410#pullrequestreview-395028251
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks good to me. Longer term I think this means the `hashed-mirrors` should instead be some sort of "script as remote store" so it can cache arbitrary fixed output derivations, not just `fetchurl`. Then we would't have to worry about customizing any derivation's logic as the mirroring logic would be completely separate.

Reviewed-by: Ericson2314 <Ericson2314@users.noreply.github.com>
