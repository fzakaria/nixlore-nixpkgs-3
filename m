From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfssl: Add patch for stripping authkey whitespaces
Date: Fri, 17 Aug 2018 10:36:24 +0000
Message-ID: <45226.rc210870613@nixpkgs.nixlore.dev>
In-Reply-To: <45226.patch.85488545d8d5@nixpkgs.nixlore.dev>
References: <45226@nixpkgs.nixlore.dev> <45226.patch.85488545d8d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45226#discussion_r210870613
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cfssl/default.nix b/pkgs/tools/security/cfssl/default.nix
> @@ -13,6 +13,10 @@ buildGoPackage rec {
>      sha256 = "0j2gz2vl2pf7ir7sc7jrwmjnr67hk4qhxw09cjx132jbk337jc9x";
>    };
>  
> +  # https://github.com/cloudflare/cfssl/pull/923 is merged
> +  # remove this patch when it becomes part of a release.
> +  patches = [ ./authkey-whitespace-trim.patch ];

Can you use fetchpatch with https://github.com/cloudflare/cfssl/commit/7e13f60773c96644db9dd8d342d42fe3a4d26f36.patch ?
