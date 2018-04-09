From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add `stubby` DNS-over-TLS service module
Date: Mon, 09 Apr 2018 06:14:01 +0000
Message-ID: <38586.rc179995032@nixpkgs.nixlore.dev>
In-Reply-To: <38586@nixpkgs.nixlore.dev>
References: <38586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38586#discussion_r179995032
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/stubby.nix b/nixos/modules/services/networking/stubby.nix
> @@ -0,0 +1,202 @@
> [...]
> +      idleTimeout = mkOption {
> +        default = 10000;
> +        type = types.int;
> +        description = "EDNS0 option for keepalive idle timeout.";
> +      };
> +
> +      listenAddresses = mkOption {
> +        default = [ "127.0.0.1" "0::1" ];

Do the default values still work here?
