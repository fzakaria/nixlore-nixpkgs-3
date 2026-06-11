From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lute: init at 1.0.0
Date: Thu, 11 Jun 2026 09:41:11 +0000
Message-ID: <511134.rc3394850892@nixpkgs.nixlore.dev>
In-Reply-To: <511134.rc3383749184@nixpkgs.nixlore.dev>
References: <511134@nixpkgs.nixlore.dev> <511134.rc3383749184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511134#discussion_r3394850892
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260611094111.bB1kOBEhuAIiujJaczvJntEK_BC-Q6tiB-AeqR9QqI8@z>

> diff --git a/pkgs/by-name/lu/lute/package.nix b/pkgs/by-name/lu/lute/package.nix
> @@ -0,0 +1,172 @@
> [...]
> +    ninja
> +
> +    # Luthier invokes git to get git's version
> +    gitMinimal
> +  ];
> +
> +  buildInputs = [
> +    (curlMinimal.override { websocketSupport = true; })

As far as I can tell `curl` does not have websocket support enabled? I'll use `curlFull` then.
