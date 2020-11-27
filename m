From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uniutils: init @ 2.27
Date: Fri, 27 Nov 2020 13:35:24 +0000
Message-ID: <85540.rc531605754@nixpkgs.nixlore.dev>
In-Reply-To: <85540.patch.909d631c8824@nixpkgs.nixlore.dev>
References: <85540@nixpkgs.nixlore.dev> <85540.patch.909d631c8824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85540#discussion_r531605754
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/uniutils/default.nix b/pkgs/tools/text/uniutils/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  buildPhase = ''
> +    make
> +  '';
> +
> +  postFixup = ''
> +    wrapProgram "$out/bin/utf8lookup" \
> +      --prefix PATH ":" ${ascii2binary}/bin:$out/bin

```suggestion
      --prefix PATH ":" "${ascii2binary}/bin"
```
