From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [wip] Statically built Nix
Date: Sun, 24 Feb 2019 19:41:24 +0000
Message-ID: <56281.rc259636915@nixpkgs.nixlore.dev>
In-Reply-To: <56281.patch.f1a5fb805194@nixpkgs.nixlore.dev>
References: <56281@nixpkgs.nixlore.dev> <56281.patch.f1a5fb805194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56281#discussion_r259636915
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
> @@ -151,4 +155,19 @@ in {
> [...]
> +
> +  brotli = super.brotli.override {
> +    staticOnly = true;
> +  };
> +
> +  curl = super.curl.override {
> +    gssSupport = false;
> +  };

I would imagine your target audience for this is users who are running and deploying on rootless "enterprise" environments such a RHEL or CentOS.  It's worth noting that in many of these setups, kerberos is used extensively for all HTTP and git authentication, so if you could get it working in this static variant it'd probably be worthwhile.
