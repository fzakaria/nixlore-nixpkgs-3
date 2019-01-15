From: "MaskRay" <MaskRay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccls: init at 0.20181225.7
Date: Tue, 15 Jan 2019 15:44:15 +0000
Message-ID: <53888.rc247945299@nixpkgs.nixlore.dev>
In-Reply-To: <53888.patch.ca6153175034@nixpkgs.nixlore.dev>
References: <53888@nixpkgs.nixlore.dev> <53888.patch.ca6153175034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53888#discussion_r247945299
X-GitHub-Login: MaskRay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/ccls/default.nix b/pkgs/development/tools/misc/ccls/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    substituteAll ${./wrapper} $out/bin/ccls
> +    chmod --reference=$out/bin/$wrapped $out/bin/ccls
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A c/c++ language server powered by libclang";
> +    homepage    = https://github.com/MaskRay/ccls;
> +    license     = licenses.mit;

It is Apache 2. Every file has been rewritten.
