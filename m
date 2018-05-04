From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z: init at 1.11
Date: Fri, 04 May 2018 07:39:59 +0000
Message-ID: <39930.rc186008073@nixpkgs.nixlore.dev>
In-Reply-To: <39930@nixpkgs.nixlore.dev>
References: <39930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39930#discussion_r186008073
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/z/default.nix b/pkgs/tools/z/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "rupa";
> +    repo = "z";
> +    rev = "v${version}";
> +    sha256 = "13zbgkj6y0qhvn5jpkrqbd4jjxjr789k228iwma5hjfh1nx7ghyb";
> +  };
> +
> +  phases = [ "unpackPhase" "installPhase" ];

I think it would be better to use `dontBuild = true;`.
