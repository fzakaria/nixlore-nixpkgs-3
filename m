From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightworks: init at 14.0.0
Date: Sun, 07 May 2017 07:12:20 +0000
Message-ID: <25552.rc115135806@nixpkgs.nixlore.dev>
In-Reply-To: <25552.patch.7a9efec8edd0@nixpkgs.nixlore.dev>
References: <25552@nixpkgs.nixlore.dev> <25552.patch.7a9efec8edd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25552#discussion_r115135806
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/lightworks/default.nix b/pkgs/applications/video/lightworks/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +        $out/lib/lightworks/spawn
> +
> +       wrapProgram $out/lib/lightworks/ntcardvt \
> +        --prefix LD_LIBRARY_PATH : ${fullPath}:$out/lib/lightworks \
> +        --set FONTCONFIG_FILE $out/lib/lightworks/fonts.conf
> +
> +       wrapProgram $out/lib/lightworks/spawn \
> +        --prefix LD_LIBRARY_PATH : ${fullPath}:$out/lib/lightworks

this wrapper can be replaced by using the `rpath` option of patchelf:

```console
 patchelf \
    --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
    --set-rpath "$out/lib/lightworks:${fullPath}" \
    $out/lib/lightworks/spawn
```
