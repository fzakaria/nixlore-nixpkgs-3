From: "twstagg" <twstagg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindery: init at 1.56.0
Date: Thu, 12 Nov 2026 18:22:46 +0000
Message-ID: <581268.rc4554556526@nixpkgs.nixlore.dev>
In-Reply-To: <581268.rc4534495799@nixpkgs.nixlore.dev>
References: <581268@nixpkgs.nixlore.dev> <581268.rc4534495799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581268#discussion_r4554556526
X-GitHub-Login: twstagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261112182246.qo6Ug92HvzbVQqzHITYjLeRuJWnhO8fIDxUQPSqt554@z>

> diff --git a/pkgs/by-name/bi/bindery/package.nix b/pkgs/by-name/bi/bindery/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +  makeWrapper,
> +  nix-update-script,
> +}:
> +
> +let
> +  pname = "bindery";

Done, `pname = "bindery";` is now a direct attribute of `buildGoModule`. `version` and `src` stay in the `let`, since `webui` needs both (`inherit src version`).
