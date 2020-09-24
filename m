From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickbms: init at 0.10.1
Date: Thu, 24 Sep 2020 04:45:42 +0000
Message-ID: <81023.rc494035711@nixpkgs.nixlore.dev>
In-Reply-To: <81023.patch.2cba3861b483@nixpkgs.nixlore.dev>
References: <81023@nixpkgs.nixlore.dev> <81023.patch.2cba3861b483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81023#discussion_r494035711
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/quickbms/default.nix b/pkgs/development/tools/parsing/quickbms/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  buildInputs = [ lzo bzip2 zlib openssl ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = {
> +    description = "Files extractor and reimporter, archives and file formats parser";
> +    homepage = "http://quickbms.com";
> +    license = licenses.gpl2;

The gpl license variants without the `Plus` or `Only` suffix are deprecated, because they do not specify the license well enough. Use `Plus` if the project has "or later" sections in the actual source code files (not the license). Otherwise, use the `Only` suffix.
 
See https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206 for more details.
