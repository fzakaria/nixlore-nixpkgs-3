From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mitos: init at 0.4.0
Date: Sun, 25 Oct 2026 11:29:47 +0000
Message-ID: <576743.rc4370672690@nixpkgs.nixlore.dev>
In-Reply-To: <576743.patch.ad34c27eb9c6@nixpkgs.nixlore.dev>
References: <576743@nixpkgs.nixlore.dev> <576743.patch.ad34c27eb9c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576743#discussion_r4370672690
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025112947.CYgBy2FQftIp5IWHNCY2-Nzv2afAKITaWeiah9212UI@z>

> diff --git a/pkgs/by-name/mi/mitos/package.nix b/pkgs/by-name/mi/mitos/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    in
> +    extraGrammars
> +    // helixGrammars
> +    // {
> +      # already fixed in the revisions mitos pins
> +      tree-sitter-perl = helixGrammars.tree-sitter-perl.overrideAttrs { postPatch = ""; };
> +      tree-sitter-tlaplus = helixGrammars.tree-sitter-tlaplus.overrideAttrs { dontPatch = true; };
> +    };

I feel like this part can leverage #562257 to override more elegantly instead.
