From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Add background option to dhcpcd
Date: Thu, 17 Oct 2019 22:01:40 +0000
Message-ID: <58526.rc336246878@nixpkgs.nixlore.dev>
In-Reply-To: <58526@nixpkgs.nixlore.dev>
References: <58526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58526#discussion_r336246878
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
> @@ -59,6 +59,16 @@ let
> [...]
> +      ${{
> +        background = "background";
> +        any = "waitip";
> +        IPv4 = "waitip 4";
> +        IPv6 = "waitip 6";
> +        both = "waitip 4\nwaitip 6";
> +        default = "";
> +      }.${cfg.wait}}

The `default` here doesn't achieve anything. If you wanted a default you'd have to use `{ ... }.${cfg.wait} or ""`. But I don't think there's any reasonable default here anyways, so it should be okay to just not have one.
