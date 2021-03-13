From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitqlient: init at 1.1.0
Date: Sat, 13 Mar 2021 12:25:45 +0000
Message-ID: <86706.rc593744963@nixpkgs.nixlore.dev>
In-Reply-To: <86706.patch.f1836038d876@nixpkgs.nixlore.dev>
References: <86706@nixpkgs.nixlore.dev> <86706.patch.f1836038d876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86706#discussion_r593744963
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitqlient/default.nix b/pkgs/applications/version-management/gitqlient/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    mv $out/homeless-shelter/GitQlient/bin $out/bin
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/francescmm/GitQlient";
> +    description = "GitQlient: Multi-platform Git client written with Qt";
> +    license = licenses.lgpl2;
> +    platforms = platforms.linux;

```suggestion
    platforms = platforms.unix;
```
It works on darwin with the following change:
```nix
  installPhase = lib.optionalString stdenv.isDarwin ''
    mkdir -p $out/Applications
    mv gitqlient.app $out/Applications
    wrapQtApp $out/Applications/gitqlient.app/Contents/MacOS/gitqlient
  '';
```
