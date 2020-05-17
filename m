From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fprintd, libfprint : update to 1.90.1
Date: Sun, 17 May 2020 16:57:27 +0000
Message-ID: <75435.rc426282278@nixpkgs.nixlore.dev>
In-Reply-To: <75435.patch.131a28e9f2e5@nixpkgs.nixlore.dev>
References: <75435@nixpkgs.nixlore.dev> <75435.patch.131a28e9f2e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75435#discussion_r426282278
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fprintd/default.nix b/pkgs/tools/security/fprintd/default.nix
> @@ -1,42 +1,70 @@
> [...]
> +    domain = "gitlab.freedesktop.org";
> +    owner = "libfprint";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0mbzk263x7f58i9cxhs44mrngs7zw5wkm62j5r6xlcidhmfn03cg";
>    };
>  
> +  outputs = [ "out" "devdoc" ];

This should go between version and src, see https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887.
