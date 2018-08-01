From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipgrep: init at 1.0
Date: Wed, 01 Aug 2018 00:16:19 +0000
Message-ID: <43887.rc206722241@nixpkgs.nixlore.dev>
In-Reply-To: <43887.rc204917841@nixpkgs.nixlore.dev>
References: <43887@nixpkgs.nixlore.dev> <43887.rc204917841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43887#discussion_r206722241
X-GitHub-Login: leenaars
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

I patched the setup.py file, now it works without defining the phases.
