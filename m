From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/containers: custom network namespaces
Date: Sun, 24 Nov 2019 21:21:39 +0000
Message-ID: <71328.rc349947929@nixpkgs.nixlore.dev>
In-Reply-To: <71328.patch.18a38433b773@nixpkgs.nixlore.dev>
References: <71328@nixpkgs.nixlore.dev> <71328.patch.18a38433b773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71328#discussion_r349947929
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-namespaces.nix b/nixos/modules/tasks/network-namespaces.nix
> @@ -0,0 +1,44 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.networking;
> +in
> +{
> +  options = {
> +    networking.namespaces = mkOption {

We could split this into its own PR actually. This would make the current PR pretty straightforward and uncontroversial, and the two options are anyway orthogonal.

WDYT?
