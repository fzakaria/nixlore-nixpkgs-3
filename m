From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] [RFC] Declarative wrappers
Date: Mon, 17 Aug 2020 13:18:13 +0000
Message-ID: <85103.rc471471836@nixpkgs.nixlore.dev>
In-Reply-To: <85103.patch.2aacb90748d2@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev> <85103.patch.2aacb90748d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103#discussion_r471471836
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/neowrap.nix b/pkgs/build-support/neowrap.nix
> @@ -0,0 +1,294 @@
> [...]
> +            ;
> +            hasInputs = pkg.buildInputs != [] || pkg.propagatedBuildInputs != [];
> +          in
> +            if !(inEncyclopedia pkg) && hasInputs then
> +              let
> +                # From some reason, pkg == knownPkg doesn't work :/ don't know
> +                # why... Never the less this should be good enough
> +                deeperPkgs = builtins.filter notInEncyclopedia (pkg.buildInputs ++ pkg.propagatedBuildInputs);

How does the neowrapper handle propagation boundaries when `buildInputs` and `propagatedBuildInputs` are the same?
For example, `libinput` depends on `pyudev` for its utilities but we do not want everything that links against `libinput` to have `pyudev` as dependency.
