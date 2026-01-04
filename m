From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sub-store: init; nixosTests.sub-store: init
Date: Sun, 04 Jan 2026 12:54:27 +0000
Message-ID: <476275.rc2659645186@nixpkgs.nixlore.dev>
In-Reply-To: <476275.patch.c272e1b0ca7d@nixpkgs.nixlore.dev>
References: <476275@nixpkgs.nixlore.dev> <476275.patch.c272e1b0ca7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476275#discussion_r2659645186
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260104125427.Cqw-SVbNjDWRhVcDwDsrbFsIXscYQLKdKecsgky3ODE@z>

> diff --git a/nixos/tests/sub-store.nix b/nixos/tests/sub-store.nix
> @@ -0,0 +1,77 @@
> [...]
> +in
> +{
> +  name = "sub-store";
> +
> +  nodes.machine =
> +    { pkgs, ... }:
> +    {
> +      networking.firewall.allowedTCPPorts = [ testPort ];

We can replace this with `services.sub-store.openFirewall = true;`.
