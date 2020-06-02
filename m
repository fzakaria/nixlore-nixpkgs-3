From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Tue, 02 Jun 2020 00:19:29 +0000
Message-ID: <88767.rc433555193@nixpkgs.nixlore.dev>
In-Reply-To: <88767.patch.fa88c7e933aa@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.patch.fa88c7e933aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r433555193
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/squeekboard/default.nix b/pkgs/applications/misc/squeekboard/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +  # Don't use buildRustPackage phases, only use it for rust deps setup
> +  configurePhase = null;
> +  buildPhase = null;
> +  checkPhase = null;
> +  installPhase = null;
> +
> +  postFixup = ''
> +    substituteInPlace "$out/share/applications/sm.puri.Squeekboard.desktop" \

```suggestion
    # Substitute the placeholder created by desktop-in.patch
    substituteInPlace "$out/share/applications/sm.puri.Squeekboard.desktop" \
```
