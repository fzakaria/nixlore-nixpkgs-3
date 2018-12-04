From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cockroachdb: create new service
Date: Tue, 04 Dec 2018 07:18:28 +0000
Message-ID: <51306.rc238549205@nixpkgs.nixlore.dev>
In-Reply-To: <51306.patch.45f6d9411469@nixpkgs.nixlore.dev>
References: <51306@nixpkgs.nixlore.dev> <51306.patch.45f6d9411469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51306#discussion_r238549205
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/cockroachdb.nix b/nixos/modules/services/databases/cockroachdb.nix
> @@ -0,0 +1,221 @@
> [...]
> +          datacenter or rack designations. Data is automatically replicated to
> +          maximize diversities of each tier. The order of tiers is used to
> +          determine the priority of the diversity, so the more inclusive
> +          localities like country should come before less inclusive localities
> +          like datacenter.  The tiers and order must be the same on all nodes.
> +          Including more tiers is better than including fewer. For example:
> +
> +              country=us,region=us-west,datacenter=us-west-1b,rack=12

Maybe use the docbook `<example/>` tag here?
