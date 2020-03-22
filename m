From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tailscale: init at 0.97-0 [20.03 backport]
Date: Sun, 22 Mar 2020 23:22:32 +0000
Message-ID: <82827.rc396158588@nixpkgs.nixlore.dev>
In-Reply-To: <82827.patch.752d9766a18b@nixpkgs.nixlore.dev>
References: <82827@nixpkgs.nixlore.dev> <82827.patch.752d9766a18b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82827#discussion_r396158588
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +buildGoModule rec {
> +  pname = "tailscale";
> +  version = "0.97-0";
> +
> +  src = fetchFromGitHub {
> +    owner = "tailscale";
> +    repo = "tailscale";
> +    rev = "dd14b658a2f42a3b4d78682e4f4f82f730262c5c";

Same here, this should be the release tag.
