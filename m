From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.options: add `optionToDoc`
Date: Tue, 29 Dec 2026 02:29:27 +0000
Message-ID: <553364.rc5081179254@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4585266036@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4585266036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r5081179254
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229022927.B-OUmIPWjRD9yLR3pb77H7BfgoGWsfVIWMMaBKQkEr8@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,480 @@ rec {
> [...]
> +        referenced = [ desc ];
> +        defs = { };
> +      }
> +    else
>        let
> -        name = showOption opt.loc;
> -        visible = opt.visible or true;
> -        docOption = {

yes, `optionAttrSetToDocList` / `optionAttrSetToDocList'` behavior is preserved - i split that refactor out into 663e7192099e79911e1164b6afb6c02d3d2d6f0b so it's easier to audit on its own

all existing tests in `lib/tests/misc.nix` and `lib/tests/modules.sh` (415 pass) still pass, and i also diffed `optionAttrSetToDocList` output directly against master on a module covering visibility modes (`false`, `"shallow"`, `"transparent"`), `emptyValue`, `example`, `defaultText`, `relatedPackages`, `attrTag`, and nested submodules and got identical output
