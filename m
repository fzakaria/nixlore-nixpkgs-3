From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keeperrl: init at alpha28
Date: Tue, 20 Aug 2019 21:00:13 +0000
Message-ID: <67076.rc315900882@nixpkgs.nixlore.dev>
In-Reply-To: <67076.patch.7823a68d2a96@nixpkgs.nixlore.dev>
References: <67076@nixpkgs.nixlore.dev> <67076.patch.7823a68d2a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67076#discussion_r315900882
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/keeperrl/default.nix b/pkgs/games/keeperrl/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  free-src = fetchFromGitHub {
> +    owner = "miki151";
> +    repo = "keeperrl";
> +    rev = version;
> +    sha256 = "0isj8ijn5a89m2r5cxk4lcsq0cydx7c0h87vgr8v5cndm3rd27cy";
> +  };
> +
> +  assets = if unfree_assets then requireFile rec {

the `rec` here is unneccesary
