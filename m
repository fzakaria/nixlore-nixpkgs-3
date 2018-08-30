From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kythe: init at 0.0.28
Date: Thu, 30 Aug 2018 15:16:35 +0000
Message-ID: <45778.rc214072014@nixpkgs.nixlore.dev>
In-Reply-To: <45778.patch.1177d9f49925@nixpkgs.nixlore.dev>
References: <45778@nixpkgs.nixlore.dev> <45778.patch.1177d9f49925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45778#discussion_r214072014
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kythe/default.nix b/pkgs/development/tools/kythe/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +      patchelf --set-rpath "${stdenv.cc.cc.lib}/lib64" $exe
> +    done
> +    cd ../
> +    cp -R ./ $out
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "kythe";

The description should be a one-liner describing what the package does, and not include the package name. 
See https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md
