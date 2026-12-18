From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-gvoice: init at 26.12
Date: Fri, 18 Dec 2026 21:52:52 +0000
Message-ID: <603357.rc4983735797@nixpkgs.nixlore.dev>
In-Reply-To: <603357.patch.1746943e236f@nixpkgs.nixlore.dev>
References: <603357@nixpkgs.nixlore.dev> <603357.patch.1746943e236f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603357#discussion_r4983735797
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218215252.ehHTbyNo_ChwaxS5cgodP7pqv771NySAYEvQzIzxaFQ@z>

> diff --git a/pkgs/by-name/ma/mautrix-gvoice/package.nix b/pkgs/by-name/ma/mautrix-gvoice/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    "main.Tag=${finalAttrs.tag}"
> +  ];
> +
> +  doCheck = true;
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests.version = testers.testVersion {

should use `versionCheckHook` in `installCheckPhase` instead, see https://ryantm.github.io/nixpkgs/hooks/versionCheckHook/#versioncheckhook
