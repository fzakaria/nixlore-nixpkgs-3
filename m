From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] DataDog Agent v6
Date: Fri, 27 Jul 2018 07:26:41 +0000
Message-ID: <40399.rc205688640@nixpkgs.nixlore.dev>
In-Reply-To: <40399.patch.924016f45f0f@nixpkgs.nixlore.dev>
References: <40399@nixpkgs.nixlore.dev> <40399.patch.924016f45f0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40399#discussion_r205688640
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dd-agent/6.nix b/pkgs/tools/networking/dd-agent/6.nix
> @@ -0,0 +1,76 @@
> [...]
> +    mkdir -p $bin/${python.sitePackages} $bin/share/datadog-agent
> +    cp -R $src/cmd/agent/dist/{conf.d,trace-agent.conf} $bin/share/datadog-agent
> +    cp -R $src/cmd/agent/dist/{checks,utils,config.py} $bin/${python.sitePackages}
> +
> +    cp -R $src/pkg/status/dist/templates $bin/share/datadog-agent
> +
> +    wrapProgram "$bin/bin/agent" \
> +        --prefix PYTHONPATH : "$bin/${python.sitePackages}"

Set is recommended over prefix.
