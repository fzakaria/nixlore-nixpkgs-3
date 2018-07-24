From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipgrep: init at 1.0
Date: Tue, 24 Jul 2018 21:29:48 +0000
Message-ID: <43887.rc204917841@nixpkgs.nixlore.dev>
In-Reply-To: <43887.patch.8a7b3f48c427@nixpkgs.nixlore.dev>
References: <43887@nixpkgs.nixlore.dev> <43887.patch.8a7b3f48c427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43887#discussion_r204917841
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ipgrep/default.nix b/pkgs/tools/networking/ipgrep/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jedisct1";
> +    repo = pname;
> +    rev = "${version}";
> +    sha256 = "1qaxvbqdalvz05aplhhrg7s4h7yx4clbfd50k46bgavhgcqqv8n3";
> +  };
> +
> +  phases = "unpackPhase installPhase fixupPhase";

Don't assign phases directly, remove that and see what it takes to make it work.
