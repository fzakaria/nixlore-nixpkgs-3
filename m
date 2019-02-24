From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [wip] Statically built Nix
Date: Sun, 24 Feb 2019 21:21:05 +0000
Message-ID: <56281.rc259640893@nixpkgs.nixlore.dev>
In-Reply-To: <56281.rc259636915@nixpkgs.nixlore.dev>
References: <56281@nixpkgs.nixlore.dev> <56281.rc259636915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56281#discussion_r259640893
X-GitHub-Login: matthewbauer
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

Yeah this is an issue. libkrb5 doesn't have good way to link statically, however:

https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=439039

kerberos heimdal might support it though.
