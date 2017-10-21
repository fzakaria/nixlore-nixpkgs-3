From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electrum: excluded plugins into arguments
Date: Sat, 21 Oct 2017 15:58:03 +0000
Message-ID: <30387.c338412282@nixpkgs.nixlore.dev>
In-Reply-To: <30387@nixpkgs.nixlore.dev>
References: <30387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30387#issuecomment-338412282
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One possibility is

```nix
packageOverrides = super: {
  electrum = super.electrum.override { plugins = [ "foo" "bar" ]; };
}
```

and in the package expression do

```nix
{ plugins ? [ ], ... }:
let
  pluginPackages = { "foo" = [ package1 package2 ]; ... };
  # ...
in
# ...
buildPythonApplication rec {
   # ...
   buildInputs = [ /* ... */ ] ++ concatMap (x: getAttr x pluginPackages) plugins;
   # ...
}
```

But I think it's simpler to just provide a default batteries included variant and a minimal variant, where the former is derived from the latter by passing additional build inputs via override.
