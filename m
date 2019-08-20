From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keeperrl: init at alpha28
Date: Tue, 20 Aug 2019 23:23:57 +0000
Message-ID: <67076.rc315944179@nixpkgs.nixlore.dev>
In-Reply-To: <67076.rc315900612@nixpkgs.nixlore.dev>
References: <67076@nixpkgs.nixlore.dev> <67076.rc315900612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67076#discussion_r315944179
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/keeperrl/default.nix b/pkgs/games/keeperrl/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +in stdenv.mkDerivation rec {
> +  name = "${pname}-${version}";
> +  version = "alpha28";
> +
> +  free-src = fetchFromGitHub {
> +    owner = "miki151";
> +    repo = "keeperrl";

I'd vote to go with the literal string, and so allow that the github repo name isn't the canonical package name. But I'm happy to change this.
