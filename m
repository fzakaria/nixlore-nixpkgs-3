From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdftk: reinit at 3.0.8
Date: Sat, 14 Dec 2019 07:50:34 +0000
Message-ID: <75534.rc357903330@nixpkgs.nixlore.dev>
In-Reply-To: <75534.patch.9fdff1c5e0cc@nixpkgs.nixlore.dev>
References: <75534@nixpkgs.nixlore.dev> <75534.patch.9fdff1c5e0cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75534#discussion_r357903330
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/pdftk/default.nix b/pkgs/tools/typesetting/pdftk/default.nix
> @@ -1,42 +1,95 @@
> [...]
> +
> +    outputHashAlgo = "sha256";
> +    outputHashMode = "recursive";
> +    outputHash = "12b7lw1zpj69pv4bpbrm6pi0ip02ay3dfj3vcy2jyikfbwdb3qcz";
> +  };
> +
> +  # Point to our local deps repo
> +  gradleInit = writeText "init.gradle" ''

Maybe this gradle fetching could be factored out into a proper fetcher for re-use eventually. But this does not need to happen as part of this PR.
