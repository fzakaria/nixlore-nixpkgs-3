From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Sun, 13 Sep 2026 11:41:45 +0000
Message-ID: <553364.c5653038483@nixpkgs.nixlore.dev>
In-Reply-To: <553364@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#issuecomment-5653038483
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260913114145.X-3N-9Dk2s6xncnYzuKNSmkFVMDfA0tPv3-unlFAJJk@z>

For the leaf detection, the cleanest way is to preserve a discriminator like `_type = "option"` on every option node, which is already what `mkOption` does.
If a module has `options.services.myService.type = mkOption ...`, then `doc.services.myService` wouldn't have `_type`, but `doc.services.myService.type` would carry `_type = "option"`.
So consumers would check `node ? _type` to differentiate an option from their intermediate attrsets

For a recursive type, we can do `$defs` / `$ref`.
If a `fileTree` submodule has a `children` option that accepts more `fileTree` submodules, `fileTree` is placed in `$defs.fileTreeNode`, and `options.fileTree."*".children."*"` would contains `"$ref" = "#/$defs/fileTreeNode"`.
That's not pretty but that's what JSON schemas does already and it at least breaks the infinite evaluation loop and keeps the schema complete

For `freeformType`, it can be represented alongside `options` at the module level as `freeformType = { type = "..."; description = "..."; }` (= `additionalProperties` in JSON schema)

Maybe replicating the full OpenAPI spec is overkill / complex, in which case i wouldn't go further than that because we can get far enough for our use-cases with `_type` discriminators, `$defs`, and exposing `freeformType`
