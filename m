From: "baroncharlus" <baroncharlus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add stubby resolver daemon service module
Date: Tue, 10 Apr 2018 02:01:27 +0000
Message-ID: <38667.rc180278912@nixpkgs.nixlore.dev>
In-Reply-To: <38667.patch.16fbe8a0d24d@nixpkgs.nixlore.dev>
References: <38667@nixpkgs.nixlore.dev> <38667.patch.16fbe8a0d24d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38667#discussion_r180278912
X-GitHub-Login: baroncharlus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/stubby.nix b/nixos/modules/services/networking/stubby.nix
> @@ -0,0 +1,205 @@
> [...]
> +        description = ''
> +          Add additional upstreams see <citerefentry><refentrytitle>stubby
> +          </refentrytitle><manvolnum>1</manvolnum></citerefentry> for an
> +          example of the entry formatting.
> +        '';
> +      };
> +
> +      enableNetBindService = mkOption {

instead of trying to parse the `listenAddresses`, which required the very inefficient `splitString`, I have simply provided the option to disable this capability if the user knows they are going to bind to ports > 1024.
