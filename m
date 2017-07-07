From: "regellosigkeitsaxiom" <regellosigkeitsaxiom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] More correct form of /etc/hosts
Date: Fri, 07 Jul 2017 18:51:12 +0000
Message-ID: <27105.rc126219902@nixpkgs.nixlore.dev>
In-Reply-To: <27105.rc125394296@nixpkgs.nixlore.dev>
References: <27105@nixpkgs.nixlore.dev> <27105.rc125394296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27105#discussion_r126219902
X-GitHub-Login: regellosigkeitsaxiom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
> @@ -187,11 +199,11 @@ in
>          "rpc".source = pkgs.glibc.out + "/etc/rpc";
>  
>          # /etc/hosts: Hostname-to-IP mappings.
> -        "hosts".text =
> +        "hosts".text = let foo = concatStringsSep " " cfg.extraLocalHosts; in

By naming this "variable" `foo` I meant that its name does not hold any significance in semantic space of whole program. It is just a technical variable for text that occurs in several (two in this case) places, an its purpose is minor increase in bug-proofness in a way that one will not change this text in one place and forget to do same in the other.

Its scope is limited to several lines, and its use is kinda obvious, so it should not be a problem (except greping source).

It is just a coding style thing, and I do not hold it dear. So if you propose how should be done, it should not be a problem at all.
