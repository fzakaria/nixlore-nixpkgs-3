From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nightcap: init at 0.6.0
Date: Thu, 03 Dec 2026 18:22:03 +0000
Message-ID: <595036.rc4789402247@nixpkgs.nixlore.dev>
In-Reply-To: <595036.patch.8ed006ee702e@nixpkgs.nixlore.dev>
References: <595036@nixpkgs.nixlore.dev> <595036.patch.8ed006ee702e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595036#discussion_r4789402247
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203182203.0lpw_GhoWKr_x0GjKdzI1uG4At_QzXsxscRHD8JNzUg@z>

> diff --git a/pkgs/by-name/ni/nightcap/package.nix b/pkgs/by-name/ni/nightcap/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    done
> +  '';
> +
> +  fixupPhase = ''
> +    install -Dm644 ${finalAttrs.src}/LICENSE "$out/share/licenses/${finalAttrs.pname}/LICENSE"
> +  '';
> +
> +  meta = with lib; {

don't use `with lib;` in meta, `lib.licenses.asl20`, `lib.platforms.linux`
