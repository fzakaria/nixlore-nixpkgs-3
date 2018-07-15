From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] markdown-pp: init at 1.4
Date: Sun, 15 Jul 2018 17:17:18 +0000
Message-ID: <43525.rc202548527@nixpkgs.nixlore.dev>
In-Reply-To: <43525.patch.6d1113d3113e@nixpkgs.nixlore.dev>
References: <43525@nixpkgs.nixlore.dev> <43525.patch.6d1113d3113e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43525#discussion_r202548527
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/markdown-pp/default.nix b/pkgs/tools/text/markdown-pp/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  pname = "MarkdownPP";
> +  version = "1.3";
> +  doCheck = false;
> +  propagatedBuildInputs = [ watchdog ];
> +  src = fetchFromGitHub {
> +    owner = "jreese";
> +    repo = "markdown-pp";
> +    rev = "8c1e3fb659ece44a2992b0e341dd5a0f2322a871";

Please us the tag instead of the commit-hash. Eg. `rev = "v${version}"`.
