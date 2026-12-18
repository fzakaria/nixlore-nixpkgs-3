From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-twitter: init at 26.12
Date: Fri, 18 Dec 2026 21:52:10 +0000
Message-ID: <603360.rc4983729508@nixpkgs.nixlore.dev>
In-Reply-To: <603360.patch.5f1c2d57b128@nixpkgs.nixlore.dev>
References: <603360@nixpkgs.nixlore.dev> <603360.patch.5f1c2d57b128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603360#discussion_r4983729508
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218215210.VgHCOqylqWBDEKcSeihpSex5Qi6OB5pMWmMG39R6aQM@z>

> diff --git a/pkgs/by-name/ma/mautrix-twitter/package.nix b/pkgs/by-name/ma/mautrix-twitter/package.nix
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
