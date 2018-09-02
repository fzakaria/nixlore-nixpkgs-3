From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Sun, 02 Sep 2018 19:42:58 +0000
Message-ID: <45670.rc214550948@nixpkgs.nixlore.dev>
In-Reply-To: <45670.patch.466beb02143f@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev> <45670.patch.466beb02143f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#discussion_r214550948
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/pki.nix b/nixos/modules/services/cluster/kubernetes/pki.nix
> @@ -0,0 +1,376 @@
> [...]
> +  (let
> +    cfsslCertPathPrefix = "${config.services.cfssl.dataDir}/cfssl";
> +    cfsslCert = "${cfsslCertPathPrefix}.pem";
> +    cfsslKey = "${cfsslCertPathPrefix}-key.pem";
> +  in
> +  {
> +
> +    services.cfssl = mkIf (top.apiserver.enable) {

This reminds me, do we have a warning not to try and do multimaster setup using `roles`?
