From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Sun, 16 Aug 2026 21:25:42 +0000
Message-ID: <553364.rc3792856643@nixpkgs.nixlore.dev>
In-Reply-To: <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r3792856643
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260816212542.Pre2R80Sv2hlr5vh9K9Vz0jpO2tnojyjUJBamE08My0@z>

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -3363,6 +3364,23 @@ runTests {
> [...]
> +        };
> +        options = (evalModules { modules = [ module ]; }).options;
> +        docTree = optionAttrSetToDocTree options;
> +      in
> +      docTree.boot.enable.name;
> +    expected = "boot.enable";
> +  };
> +

Not a lot of direct coverage. That would be a problem if we'd want the new function to take over.
Attrset and submodule are missing.
So is attrTag, but that's not supported yet?
