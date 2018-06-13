From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: improvements
Date: Wed, 13 Jun 2018 09:16:19 +0000
Message-ID: <41884.rc195010599@nixpkgs.nixlore.dev>
In-Reply-To: <41884.rc194778368@nixpkgs.nixlore.dev>
References: <41884@nixpkgs.nixlore.dev> <41884.rc194778368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41884#discussion_r195010599
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/default.nix b/nixos/modules/services/cluster/kubernetes/default.nix
> @@ -103,12 +103,18 @@ let
> [...]
> +      throw "Verbatim CNI-config and CNI configDir cannot both be set."
> +    else if !(isNull cfg.kubelet.cni.configDir) then
> +      cfg.kubelet.cni.configDir
> +    else
> +      (pkgs.buildEnv {
> +        name = "kubernetes-cni-config";
> +        paths = imap (i: entry:
> +          pkgs.writeTextDir "${toString (10+i)}-${entry.type}.conf" (builtins.toJSON entry)

I don't know what other modules do when writing files to the store? Is it standard practice to write such header in all NixOS module generated files? In any case, yes, let's consider it for a separate PR :)
