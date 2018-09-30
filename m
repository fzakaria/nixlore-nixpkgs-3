From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: add hostname to /etc/hosts by default, simplify
Date: Sun, 30 Sep 2018 20:31:43 +0000
Message-ID: <47241.rc221472416@nixpkgs.nixlore.dev>
In-Reply-To: <47241.patch.c57892462bf2@nixpkgs.nixlore.dev>
References: <47241@nixpkgs.nixlore.dev> <47241.patch.c57892462bf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47241#discussion_r221472416
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
> @@ -192,6 +198,33 @@ in
> [...]
> +      assertion = !cfg.enableIPv6 || localhostMapped6;
> +      message = "`networking.hosts` doesn't map `::1` to `localhost`";
> +    } {
> +      assertion = !localhostMultiple;
> +      message = ''
> +        `networking.hosts` maps a non-loopback address to `localhost`. Generated
> +        `/etc/hosts` might make `localhost` resolve to that non-loopback address instead
> +        of `127.0.0.1` and `::1` which would break some applications. Please use

This message should be simplified. It is also not very correct, because one may map "127.0.0.2" to localhost and it would be perfectly correct mapping
