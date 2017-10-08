From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Minio exporter
Date: Sun, 08 Oct 2017 14:09:20 +0000
Message-ID: <30216.rc143355712@nixpkgs.nixlore.dev>
In-Reply-To: <30216.patch.e7e4e0c3b6b0@nixpkgs.nixlore.dev>
References: <30216@nixpkgs.nixlore.dev> <30216.patch.e7e4e0c3b6b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30216#discussion_r143355712
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/minio-exporter.nix b/nixos/modules/services/monitoring/prometheus/minio-exporter.nix
> @@ -0,0 +1,117 @@
> [...]
> +        description = ''
> +          The value of the Minio access key.
> +          It is required in order to connect to the server.
> +          By default this uses the one from the local minio server if enabled
> +          and <literal>config.services.minio.accessKey</literal>.
> +        '';
> +      } // optionalAttrs (config.services.minio.enable && config.services.minio.accessKey != "") {
> +        default = config.services.minio.accessKey;

by default minio keys are generated on startup.
