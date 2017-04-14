From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Stencyl package
Date: Fri, 14 Apr 2017 06:19:19 +0000
Message-ID: <24881.rc111534425@nixpkgs.nixlore.dev>
In-Reply-To: <24881.patch.fe17450c8b6e@nixpkgs.nixlore.dev>
References: <24881@nixpkgs.nixlore.dev> <24881.patch.fe17450c8b6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24881#discussion_r111534425
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/stencyl/default.nix b/pkgs/development/tools/stencyl/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +  in ''
> +    mkdir -p $out/bin $out/share
> +    mv * $out/share
> +    makeWrapper "$out/share/Stencyl" "$out/bin/stencyl" \
> +      --prefix LD_LIBRARY_PATH : "${libPath}" \
> +      --prefix PATH : "${binPath}"
> +  '';
> +

Please also add a meta section.
