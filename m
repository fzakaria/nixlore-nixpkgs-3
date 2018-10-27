From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/networking: do not copy /etc/rpc on non-glibc systems
Date: Sat, 27 Oct 2018 23:25:36 +0000
Message-ID: <49311.rc228729547@nixpkgs.nixlore.dev>
In-Reply-To: <49311.patch.2eca06511632@nixpkgs.nixlore.dev>
References: <49311@nixpkgs.nixlore.dev> <49311.patch.2eca06511632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49311#discussion_r228729547
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
> @@ -251,6 +248,9 @@ in
>          "resolv.conf".source = "${pkgs.systemd}/lib/systemd/resolv.conf";
>        } // optionalAttrs (config.services.resolved.enable && dnsmasqResolve) {
>          "dnsmasq-resolv.conf".source = "/run/systemd/resolve/resolv.conf";
> +      } // optionalAttrs (!pkgs.stdenv.hostPlatform.isMusl) {

I would put hostPlatform.libc == “glibc” to be more specific.
