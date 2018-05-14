From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] DataDog Agent v6
Date: Mon, 14 May 2018 18:42:09 +0000
Message-ID: <40399.rc188056997@nixpkgs.nixlore.dev>
In-Reply-To: <40399.rc187809103@nixpkgs.nixlore.dev>
References: <40399@nixpkgs.nixlore.dev> <40399.rc187809103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40399#discussion_r188056997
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

You are right. In that case 

`sed -e 's|PyChecksPath =.*|PyChecksPath = "'"$bin"'/${python.sitePackages}"|' \`
