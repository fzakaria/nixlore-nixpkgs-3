From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Invidious: init
Date: Sat, 31 Aug 2019 00:36:07 +0000
Message-ID: <67664.rc319704186@nixpkgs.nixlore.dev>
In-Reply-To: <67664.rc319582414@nixpkgs.nixlore.dev>
References: <67664@nixpkgs.nixlore.dev> <67664.rc319582414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67664#discussion_r319704186
X-GitHub-Login: jonringer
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

you're going to hate me.... but I just got:
```
hash mismatch in fixed-output derivation '/nix/store/j02fmn53mbpgmw4ff1m430i62sspy80d-invidious':
  wanted: sha256:026ywx2a32m48lniwln5d54iscmvvc5q6y619aj5wvprwsyyqcz3
  got:    sha256:1z3s9qq6bzzgwjyijffy46cby2f8n03461a0ykpwsjhlyd9ls8bf
```
