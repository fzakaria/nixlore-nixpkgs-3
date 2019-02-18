From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruby: export generic builder
Date: Mon, 18 Feb 2019 01:35:10 +0000
Message-ID: <55636.rc257537194@nixpkgs.nixlore.dev>
In-Reply-To: <55636.patch.7297606ff7b2@nixpkgs.nixlore.dev>
References: <55636@nixpkgs.nixlore.dev> <55636.patch.7297606ff7b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55636#discussion_r257537194
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -97,7 +97,7 @@ let
>            (import ./patchsets.nix {
>              inherit patchSet useRailsExpress ops;
>              patchLevel = ver.patchLevel;
> -          })."${ver.majMinTiny}";
> +          })."${ver.majMinTiny}" or [];

I think that, if we’re doing this, the existing rubies should be built using `mkRuby`, and their patches should be passed into it. (I’d be fine with getting rid of patchsets.nix and just inlining the patches here — there are a lot fewer patches than there used to be.)
