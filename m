From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add nix-prefetch-source
Date: Tue, 10 Jan 2017 12:03:07 +0000
Message-ID: <21734.rc95350432@nixpkgs.nixlore.dev>
In-Reply-To: <21734.rc95340244@nixpkgs.nixlore.dev>
References: <21734@nixpkgs.nixlore.dev> <21734.rc95340244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21734#discussion_r95350432
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchsource/default.nix b/pkgs/build-support/fetchsource/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +      --prefix PATH : ${nix-prefetch-scripts}/bin \
> +    ;
> +  '';
> +  passthru = {
> +    import = path:
> +      let
> +        json = lib.importJSON path;
> +        fetchFunction = builtins.getAttr json.type pkgs;

Yeah I can see how the generated file will probably come from an untrusted source in the future. Anyways, it's an improvement and shouldn't be a blocker for this PR.
