From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden: init at 1.15.2
Date: Fri, 02 Aug 2019 21:14:09 +0000
Message-ID: <65764.rc310299886@nixpkgs.nixlore.dev>
In-Reply-To: <65764.patch.2372dc2673cc@nixpkgs.nixlore.dev>
References: <65764@nixpkgs.nixlore.dev> <65764.patch.2372dc2673cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65764#discussion_r310299886
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden/default.nix b/pkgs/tools/security/bitwarden/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    makeWrapper ${electron_5}/bin/electron $out/bin/bitwarden \
> +    --add-flags $out/share/Bitwarden/resources/app.asar \
> +    "''${gappsWrapperArgs[@]}" \
> +    --prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath [ stdenv.cc.cc libsecret ]}"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A secure and free password manager for all of your devices.";

```suggestion
    description = "A secure and free password manager for all of your devices";
```

See contributing guidelines, no periods at the end of `description`.
