From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra with extra mods
Date: Thu, 03 Jan 2019 20:00:46 +0000
Message-ID: <53300.rc245116547@nixpkgs.nixlore.dev>
In-Reply-To: <53300.rc245070016@nixpkgs.nixlore.dev>
References: <53300@nixpkgs.nixlore.dev> <53300.rc245070016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53300#discussion_r245116547
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra/builds.nix b/pkgs/games/openra/builds.nix
> @@ -0,0 +1,34 @@
> [...]
> +      $out/thirdparty/fetch-thirdparty-deps.sh
> +    '';
> +  } // args));
> +
> +in rec {
> +  buildOpenRAEngine = { name ? null, version, description, homepage, mods, src, installExperimental ? "" }@engine:
> +    let builder = name: pkgs.callPackage ./engine.nix (common // {
> +      engine = engine // { inherit name installExperimental; };

Nope, that is not how destructering of attrs work in Nix:
```nix
(({ foo ? null }@attrs: attrs) {}).foo
```
`error: attribute 'foo' missing, at (string):1:1`
```nix
(({ foo ? null }@attrs: attrs // { inherit foo; }) {}).foo
```
`null`
