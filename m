From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfssl: Add patch for stripping authkey whitespaces
Date: Fri, 17 Aug 2018 10:42:15 +0000
Message-ID: <45226.rc210871684@nixpkgs.nixlore.dev>
In-Reply-To: <45226.rc210870613@nixpkgs.nixlore.dev>
References: <45226@nixpkgs.nixlore.dev> <45226.rc210870613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45226#discussion_r210871684
X-GitHub-Login: srhb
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

Not quite, you used the right commit hash. ;)
