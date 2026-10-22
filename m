From: "giomf" <giomf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mitos: init at 0.4.0
Date: Thu, 22 Oct 2026 15:53:13 +0000
Message-ID: <576743.rc4350525688@nixpkgs.nixlore.dev>
In-Reply-To: <576743.rc4349995523@nixpkgs.nixlore.dev>
References: <576743@nixpkgs.nixlore.dev> <576743.rc4349995523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576743#discussion_r4350525688
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022155313.Mq9pn-EqsheQO6AdeHN8T-Osct5TkRh_javXHZB-wg4@z>

> diff --git a/pkgs/by-name/mi/mitos/package.nix b/pkgs/by-name/mi/mitos/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +  helix,
> +  removeReferencesTo,
> +  installShellFiles,
> +  git,
> +  versionCheckHook,
> +}:
> +
> +rustPlatform.buildRustPackage (

Looking closer at helix, I noticed it's split into helix-unwrapped (the binary) and a helix wrapper that points HELIX_RUNTIME at the grammars, so grammar changes only rebuild the cheap wrapper. mitos currently bakes the runtime in via MITOS_DEFAULT_RUNTIME, so any grammar change, including changes to helix's grammar overlays it reuses, triggers a full Rust rebuild. I'll mirror the helix structure using MITOS_RUNTIME.
