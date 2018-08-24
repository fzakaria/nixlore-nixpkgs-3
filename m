From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zeronet: init
Date: Fri, 24 Aug 2018 15:08:07 +0000
Message-ID: <44842.rc212659918@nixpkgs.nixlore.dev>
In-Reply-To: <44842.rc212645620@nixpkgs.nixlore.dev>
References: <44842@nixpkgs.nixlore.dev> <44842.rc212645620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44842#discussion_r212659918
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zeronet.nix b/nixos/modules/services/networking/zeronet.nix
> @@ -0,0 +1,102 @@
> [...]
> +      description = "Path to the zeronet data directory.";
> +    };
> +
> +    logDir = mkOption {
> +      type = types.path;
> +      default = "/var/log/zeronet";
> +      example = "/home/okina/zeronet/log";
> +      description = "Path to the zeronet log directory.";

stdout/stderr should work automatically. If it's not possible to tell it to output like that, /proc/self/fd/{1,2} might work
