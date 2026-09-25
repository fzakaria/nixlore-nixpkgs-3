From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add Gramps Web packages
Date: Fri, 25 Sep 2026 15:53:48 +0000
Message-ID: <566475.rc4106254332@nixpkgs.nixlore.dev>
In-Reply-To: <566475.rc4103420878@nixpkgs.nixlore.dev>
References: <566475@nixpkgs.nixlore.dev> <566475.rc4103420878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566475#discussion_r4106254332
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260925155348.xalHepUMSXVsTfzj1nOzbWwln7VOAqO_XNGHat9LYE0@z>

> diff --git a/pkgs/development/python-modules/gedcom7/default.nix b/pkgs/development/python-modules/gedcom7/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "gedcom7" ];
> +
> +  meta = {
> +    description = "GEDCOM 7 parser and serializer for Python";
> +    homepage = "https://github.com/DavidMStraub/python-gedcom7";
> +    changelog = "https://github.com/DavidMStraub/python-gedcom7/releases/tag/v${finalAttrs.version}";

Applied your suggestion.

For context: I'd originally used `finalAttrs.version` deliberately: there's an open nixpkgs issue (#367739) about `finalAttrs.src.tag` breaking if `src` is ever overridden to use `rev`.
