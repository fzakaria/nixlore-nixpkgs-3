From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] DataDog Agent v6
Date: Sun, 13 May 2018 18:11:12 +0000
Message-ID: <40399.rc187809103@nixpkgs.nixlore.dev>
In-Reply-To: <40399.patch.924016f45f0f@nixpkgs.nixlore.dev>
References: <40399@nixpkgs.nixlore.dev> <40399.patch.924016f45f0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40399#discussion_r187809103
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dd-agent/6.nix b/pkgs/tools/networking/dd-agent/6.nix
> @@ -0,0 +1,74 @@
> [...]
> +  in [
> +    "-ldflags=${ldFlags}"
> +  ];
> +  buildFlags = "-tags cpython";
> +
> +  # DataDog use paths relative to the agent binary, so fix these.
> +  postPatch = ''
> +    sed -e "s|PyChecksPath =.*|PyChecksPath = \"$bin/${python.sitePackages}\"|" \

I expect this to do the same and it is simpler (no escaping). Apply in multiple places. 
`sed -e 's|PyChecksPath =.*|PyChecksPath = "$bin/${python.sitePackages}"|' \`
