From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hopper: fix libxml2 dynamic linking issue
Date: Wed, 11 Dec 2019 22:30:42 +0000
Message-ID: <75522.rc356870540@nixpkgs.nixlore.dev>
In-Reply-To: <75522.patch.970e6452ed5f@nixpkgs.nixlore.dev>
References: <75522@nixpkgs.nixlore.dev> <75522.patch.970e6452ed5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75522#discussion_r356870540
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/hopper/default.nix b/pkgs/development/tools/analysis/hopper/default.nix
> @@ -1,42 +1,57 @@
> [...]
> +
>      cp $sourceRoot/opt/hopper-${rev}/bin/Hopper $out/bin/hopper
>      cp -r $sourceRoot/opt/hopper-${rev}/lib $out
>      cp -r $sourceRoot/usr/share $out/share
> -    patchelf \
> -      --set-interpreter ${stdenv.glibc}/lib/ld-linux-x86-64.so.2 \
> -      $out/bin/hopper
>    '';

For extra points:

```suggestion

  postFixup = ''
    substituteInPlace "$out/share/applications/hopper-${rev}.desktop" \
      --replace "Exec=/opt/hopper-${rev}/bin/Hopper" "Exec=$out/bin/hopper"
  '';
```
