From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [wip] Statically built Nix
Date: Sun, 24 Feb 2019 22:45:48 +0000
Message-ID: <56281.rc259645541@nixpkgs.nixlore.dev>
In-Reply-To: <56281.rc259637026@nixpkgs.nixlore.dev>
References: <56281@nixpkgs.nixlore.dev> <56281.rc259637026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56281#discussion_r259645541
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
> @@ -151,4 +155,19 @@ in {
> [...]
> +  };
> +
> +  curl = super.curl.override {
> +    gssSupport = false;
> +  };
> +
> +  nix = super.nix.overrideAttrs (_: {
> +    NIX_LDFLAGS = "-lssl -lbrotlicommon -lssh2 -lz -lnghttp2 -lcrypto";

I think the issue was that all of these need to be propagated in static. static linking requires knowing where all of the needed libraries are.
