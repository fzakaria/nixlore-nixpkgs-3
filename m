From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kubernetes: 1.9.7 -> 1.10.3
Date: Fri, 25 May 2018 09:29:10 +0000
Message-ID: <41073.rc190839643@nixpkgs.nixlore.dev>
In-Reply-To: <41073.patch.996849ab8644@nixpkgs.nixlore.dev>
References: <41073@nixpkgs.nixlore.dev> <41073.patch.996849ab8644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41073#discussion_r190839643
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/default.nix b/nixos/modules/services/cluster/kubernetes/default.nix
> @@ -339,9 +370,9 @@ in {
>          type = types.str;
>        };
>  
> -      admissionControl = mkOption {
> +      enableAdmissionPlugins = mkOption {

What change does this require a user of admissionControl to make? If any, this should be documented in the release notes for 18.09
