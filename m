From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cssmodules-language-server: init at 1.5.2
Date: Tue, 30 Dec 2025 00:14:31 +0000
Message-ID: <464012.rc2651975449@nixpkgs.nixlore.dev>
In-Reply-To: <464012.patch.22fb60855f06@nixpkgs.nixlore.dev>
References: <464012@nixpkgs.nixlore.dev> <464012.patch.22fb60855f06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464012#discussion_r2651975449
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251230001431.2TQzLwrxeH-tE8QBWpKJ9g4ocw0wdx9sb_PFHnKOQtU@z>

> diff --git a/pkgs/by-name/cs/cssmodules-language-server/package.nix b/pkgs/by-name/cs/cssmodules-language-server/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    repo = name;
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-9RZNXdmBP4OK7k/0LuuvqxYGG2fESYTCFNCkAWZQapk=";
> +  };
> +
> +  npmDepsHash = "sha256-1CnCgut0Knf97+YHVJGUZqnRId/BwHw+jH1YPIrDPCA=";
> +
> +  meta = with lib; {

Please move this `with lib;` to only `maintainers = with lib.maintainers; [ ... ]`
