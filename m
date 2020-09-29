From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-pdf: init at 3.0.1
Date: Tue, 29 Sep 2020 03:48:45 +0000
Message-ID: <82270.rc496361419@nixpkgs.nixlore.dev>
In-Reply-To: <82270.r498044311@nixpkgs.nixlore.dev>
References: <82270@nixpkgs.nixlore.dev> <82270.r498044311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82270#discussion_r496361419
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups-pdf/default.nix b/pkgs/misc/cups-pdf/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A virtual PDF printer for CUPS";
> +    homepage = "https://www.cups-pdf.de";
> +    license = licenses.gpl2;

The gpl license variants without the `Plus` or `Only` suffix are deprecated, because they do not specify the license well enough. Use `Plus` if the project has "or later" sections in the actual source code files (not the license). Otherwise, use the `Only` suffix.
 
See https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206 for more details.
