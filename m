From: "bene1618" <bene1618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Add background option to dhcpcd
Date: Fri, 18 Oct 2019 04:30:53 +0000
Message-ID: <58526.rc336316703@nixpkgs.nixlore.dev>
In-Reply-To: <58526.rc336246878@nixpkgs.nixlore.dev>
References: <58526@nixpkgs.nixlore.dev> <58526.rc336246878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58526#discussion_r336316703
X-GitHub-Login: bene1618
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

Seems I was a bit tired. The dhcpcd default behaviour is selected with the option "if-carrier-up". And due to @gloaming's comment, this behaviour should differ from the other options available. The relevant part in the dhcpcd man page is:

> If any interface reports a working carrier then dhcpcd will try and obtain a lease before forking to the background, otherwise it will fork right away.
