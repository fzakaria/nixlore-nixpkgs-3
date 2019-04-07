From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] packr: init at 2.1.0
Date: Sun, 07 Apr 2019 03:38:24 +0000
Message-ID: <59054.rc272816502@nixpkgs.nixlore.dev>
In-Reply-To: <59054.rc272800013@nixpkgs.nixlore.dev>
References: <59054@nixpkgs.nixlore.dev> <59054.rc272800013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59054#discussion_r272816502
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -10,6 +10,8 @@
>  # modSha256 is the sha256 of the vendored dependencies
>  , modSha256
>  
> +, modAttrs ? {}

This part of the interface is the part I think could be improved. As is, it's a set of attributes to add to the `mkDerviation` call. Something closer to `.override` and `.overrideAttrs` would make it more consistent with the rest of nixpkgs.

The naive way to do this is to pass those two functions as attributes, and then apply them to `go-modules` like so:
```nix
{
# ...
, modOverrides ? {}
, modAttrOverrides ? attrs: {}
}:
# ...
let go-modules' = (go-modules.override modOverrides).overrideAttrs modAttrOverrides;
in ...
```

But maybe there's a cleaner way where the `go-modules` are an optional attribute to the main builder.
```nix
let defaultBuildGoModules = attrs:  buildGoModules {
    inherit (attrs) src sourceRoot;
    sha256 = attrs.modSha256;
  };
in
{
# ...
go-modules ? defaultBuildGoModules attrs
}@attrs:
```
in which case the caller can use
```nix
let
  src = fetchFromGitHub {};
  sourceRoot = "source/v2";
in
  buildGoModule {
    inherit src sourceRoot;
    go-modules = buildGoModules { 
      inherit src sourceRoot;
      sha256 = "...";
      postBuild = "...";
    };
}
```
Since there's a space to put `postBuild` in the `buildGoModules` call, `.override` and `.overrideAttrs` aren't required. Since the call is explicit, they're still available if necessary.

The other direction to go, is to assert that the modules build step should be kept simple, and instead only offer an extra `modPostBuild` attribute, a bit like `fetchurl` only offering a `postFetch` hook.

Do any of these seem like better options to you?
