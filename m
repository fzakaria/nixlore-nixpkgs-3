From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] avahi: set service directory and refactor module
Date: Fri, 24 May 2019 13:14:23 +0000
Message-ID: <61945.rc287353531@nixpkgs.nixlore.dev>
In-Reply-To: <61945.patch.18086581c2d9@nixpkgs.nixlore.dev>
References: <61945@nixpkgs.nixlore.dev> <61945.patch.18086581c2d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61945#discussion_r287353531
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
> @@ -39,215 +37,241 @@ let
> [...]
> +      path = [ pkgs.coreutils pkgs.avahi ];
> 
> -        script =
> -          ''
> -            # Make NSS modules visible so that `avahi_nss_support ()' can
> -            # return a sensible value.
> -            export LD_LIBRARY_PATH="${config.system.nssModules.path}"
> +      preStart = "mkdir -p /run/avahi-daemon";

Since you're refactoring this already, I suggest making this
```nix
{
  systemd.tmpfiles.rules = [ "d /run/avahi-daemon - avahi avahi -" ];
}
```

(untested)
