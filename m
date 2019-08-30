From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Invidious: init
Date: Fri, 30 Aug 2019 16:30:08 +0000
Message-ID: <67664.rc319588116@nixpkgs.nixlore.dev>
In-Reply-To: <67664.rc319582414@nixpkgs.nixlore.dev>
References: <67664@nixpkgs.nixlore.dev> <67664.rc319582414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67664#discussion_r319588116
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/invidious/default.nix b/pkgs/servers/invidious/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +crystal.buildCrystalPackage rec {
> +  pname = "invidious";
> +  version = "0.19.1";
> +
> +  src = fetchgit {
> +    url = "https://github.com/omarroth/invidious.git";
> +    rev = version;
> +    sha256 = "026ywx2a32m48lniwln5d54iscmvvc5q6y619aj5wvprwsyyqcz3";

Oh yeah and just now when I wanted to build it with that hash:
```
hash mismatch in fixed-output derivation '/nix/store/zh66m0qy9rwlm9qkvvdl7q90qgn2nfqd-invidious':
  wanted: sha256:1j8cpijgin8p1hhg89pcmls59675rs9vir45dycas30cl4xmh4cn
  got:    sha256:026ywx2a32m48lniwln5d54iscmvvc5q6y619aj5wvprwsyyqcz3
```

I think `deepClone` *is* the cause of it unfortunately..
