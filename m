From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add nix-prefetch-source
Date: Tue, 10 Jan 2017 11:53:08 +0000
Message-ID: <21734.rc95349021@nixpkgs.nixlore.dev>
In-Reply-To: <21734.rc95340244@nixpkgs.nixlore.dev>
References: <21734@nixpkgs.nixlore.dev> <21734.rc95340244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21734#discussion_r95349021
X-GitHub-Login: timbertson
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

You mean just a subset of allowed functions as fetchers? That should be fine. I didn't expect to need to protect against malicious input, but it probably can't hurt to limit the options to only what we need.
