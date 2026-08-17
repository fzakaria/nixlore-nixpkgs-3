From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Mon, 17 Aug 2026 02:07:21 +0000
Message-ID: <553364.rc3793425173@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc3792856643@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc3792856643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r3793425173
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260817020721.uVuIgp6lcquRgM5_ENcui0TmPg1VeSuegF_0DYSESbg@z>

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

addressed
