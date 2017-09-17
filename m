From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glusterfs service: add support for TLS communication
Date: Sun, 17 Sep 2017 13:29:34 +0000
Message-ID: <27340.rc139310527@nixpkgs.nixlore.dev>
In-Reply-To: <27340.patch.8ed758696c32@nixpkgs.nixlore.dev>
References: <27340@nixpkgs.nixlore.dev> <27340.patch.8ed758696c32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27340#discussion_r139310527
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/glusterfs.nix b/nixos/modules/services/network-filesystems/glusterfs.nix
> @@ -30,6 +46,39 @@ in
> [...]
> +              type = types.path;
> +              description = "Path to the certificate used for TLS.";
> +            };
> +
> +            caCert = mkOption {
> +              default = null;
> +              type = types.path;
> +              description = "Path certificate authority used to signe the cluster certificates.";

2 small typos: Path `to` and `signe` -> `sign`.
