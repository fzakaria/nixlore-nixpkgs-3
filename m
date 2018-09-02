From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Sun, 02 Sep 2018 19:36:24 +0000
Message-ID: <45670.rc214550779@nixpkgs.nixlore.dev>
In-Reply-To: <45670.patch.466beb02143f@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev> <45670.patch.466beb02143f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#discussion_r214550779
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/default.nix b/nixos/modules/services/cluster/kubernetes/default.nix
> @@ -230,556 +126,22 @@ in {
>        type = types.path;
>      };
>  
> +    easyCerts = mkOption {
> +      description = "Automatically setup x509 certificates and keys for the entire cluster.";

Maybe this should refer to the documentation for a quick rundown on how it works?
