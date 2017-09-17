From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glusterfs service: add support for TLS communication
Date: Sun, 17 Sep 2017 16:04:57 +0000
Message-ID: <27340.rc139314257@nixpkgs.nixlore.dev>
In-Reply-To: <27340.rc139310975@nixpkgs.nixlore.dev>
References: <27340@nixpkgs.nixlore.dev> <27340.rc139310975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27340#discussion_r139314257
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/glusterfs.nix b/nixos/modules/services/network-filesystems/glusterfs.nix
> @@ -40,7 +89,14 @@ in
>  
>      services.rpcbind.enable = true;
>  
> +    environment.etc = mkIf (cfg.tlsSettings != null) {
> +      "ssl/glusterfs.pem".source = cfg.tlsSettings.tlsPem;
> +      "ssl/glusterfs.key".source = cfg.tlsSettings.tlsKey;
> +      "ssl/glusterfs.ca".source = cfg.tlsSettings.caCert;

Is there a particular reason for requiring the use of `environment.etc`? Compared to, say, using `preStart` or a dedicated unit for this purpose?
