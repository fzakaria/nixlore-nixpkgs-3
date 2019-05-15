From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g2o: init at 2019-04-07
Date: Wed, 15 May 2019 16:40:33 +0000
Message-ID: <61344.rc284348995@nixpkgs.nixlore.dev>
In-Reply-To: <61344.patch.655e9dcfd8c7@nixpkgs.nixlore.dev>
References: <61344@nixpkgs.nixlore.dev> <61344.patch.655e9dcfd8c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61344#discussion_r284348995
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/g2o/default.nix b/pkgs/development/libraries/g2o/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  pname = "g2o-unstable";
> +  version = "2019-04-07";
> +
> +  src = fetchFromGitHub {
> +    owner = "RainerKuemmerle";
> +    repo = "g2o";

If you make the `pname = "g2o";` change you could set this to `repo = pname;`
