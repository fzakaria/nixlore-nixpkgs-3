From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Define {build,host,target}Platform in stdenv
Date: Mon, 20 Feb 2023 22:00:22 +0000
Message-ID: <27179.rc1112352186@nixpkgs.nixlore.dev>
In-Reply-To: <27179.rc1112222193@nixpkgs.nixlore.dev>
References: <27179@nixpkgs.nixlore.dev> <27179.rc1112222193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27179#discussion_r1112352186
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -0,0 +1,150 @@
> [...]
> +            lib.unique (lib.concatMap (input: input.__propagatedImpureHostDeps or []) (stdenv.extraBuildInputs ++ lib.concatLists (lib.reverseList dependencies')));
> +          computedPropagatedImpureHostDeps =
> +            lib.unique (lib.concatMap (input: input.__propagatedImpureHostDeps or []) (lib.concatLists (lib.reverseList propagatedDependencies')));
> +        in
> +        {
> +          builder = attrs.realBuilder or stdenv.shell;
> +          args = attrs.args or ["-e" (attrs.builder or ./default-builder.sh)];
> +          inherit stdenv;

I tested until that part but yes it might be before because it is a code movement.
