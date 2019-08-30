From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Invidious: init
Date: Fri, 30 Aug 2019 16:29:23 +0000
Message-ID: <67664.rc319587871@nixpkgs.nixlore.dev>
In-Reply-To: <67664.rc319582414@nixpkgs.nixlore.dev>
References: <67664@nixpkgs.nixlore.dev> <67664.rc319582414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67664#discussion_r319587871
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

Weird, I was pretty sure I checked for this. I hope the `deepClone = true` isn't the cause of this.
