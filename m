From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nylas-mail: 2.0.32
Date: Tue, 27 Jun 2017 19:58:57 +0000
Message-ID: <25600.rc124379394@nixpkgs.nixlore.dev>
In-Reply-To: <25600.patch.407324faa9b1@nixpkgs.nixlore.dev>
References: <25600@nixpkgs.nixlore.dev> <25600.patch.407324faa9b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25600#discussion_r124379394
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/nylas-mail/default.nix b/pkgs/applications/networking/mailreaders/nylas-mail/default.nix
> @@ -0,0 +1,137 @@
> [...]
> +      fetchurl {
> +        url = "https://edgehill.s3-us-west-2.amazonaws.com/${version}-${subVersion}/linux-deb/x64/NylasMail.deb";
> +        sha256 = "40060aa1dc3b5187b8ed4a07b9de3427e3c5a291df98c2c82395647fa2aa4ada";
> +      }
> +    else
> +      throw "NylasMail is not supported on ${stdenv.system}";
> +
> +  # Build dependencies

Input propagation refers to build environments not runtime.
