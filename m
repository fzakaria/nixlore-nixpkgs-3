From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Verify doc examples
Date: Wed, 17 Oct 2018 05:57:05 +0000
Message-ID: <48497.rc225788247@nixpkgs.nixlore.dev>
In-Reply-To: <48497.patch.d035cda270fa@nixpkgs.nixlore.dev>
References: <48497@nixpkgs.nixlore.dev> <48497.patch.d035cda270fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48497#discussion_r225788247
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/default.nix b/doc/default.nix
> @@ -6,7 +6,8 @@ in
>  pkgs.stdenv.mkDerivation {
>    name = "nixpkgs-manual";
>  
> -  buildInputs = with pkgs; [ pandoc libxml2 libxslt zip jing  xmlformat ];
> +  buildInputs = with pkgs; [ pandoc libxml2 libxslt zip jing xmlformat
> +    python36 nix ];

python3 is sufficient. Note that soon I intend to make python37 the default, and this code will still work fine then.
