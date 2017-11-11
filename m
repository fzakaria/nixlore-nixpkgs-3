From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: do not know how to unpack source archive ...
Date: Sat, 11 Nov 2017 12:38:15 +0000
Message-ID: <31464.c343661925@nixpkgs.nixlore.dev>
In-Reply-To: <31464@nixpkgs.nixlore.dev>
References: <31464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31464#issuecomment-343661925
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added a setupHook in luarocks but it doesn't seem to trigger (It's not easy to debug hooks in nixos, I've added some more logging in stdenv). So I figure the setupHook triggers only for dependant inputs so I tried to write fetchrock so that it adds luarocks (and thus its unpack hook)
```
  fetchrock = fetchzip.overrideDerivation (
  {nativeBuildInputs, ...} @ args:
  removeAttrs args [ nativeBuildInputs] // { nativeBuildInputs= nativeBuildInputs ++ [ luarocks ];}
  );
```
but this fails with
```
error: while evaluating the attribute ‘src’ of the derivation ‘lpeg-0.12’ at /home/teto/nixpkgs2/pkgs/stdenv/generic/make-derivation.nix:98:11:
while evaluating the attribute ‘overrideDerivation’ at /home/teto/nixpkgs2/lib/customisation.nix:87:9:
overrideDerivation not yet supported for functors
```
Usually I would use overrideAttrs but fetchzip doesn't have that. I am not sure I get this part of techzip/default.nix either, seems like it binds one of the variables (aka create a partial ?)
```
 # Hackety-hack: we actually need unzip hooks, too
(x: {nativeBuildInputs = x.nativeBuildInputs++ [unzip];})
```
