From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microwindows: init at unstable-2019-05-20
Date: Sun, 01 Sep 2019 19:20:06 +0000
Message-ID: <61837.rc319771887@nixpkgs.nixlore.dev>
In-Reply-To: <61837.patch.890916d817c2@nixpkgs.nixlore.dev>
References: <61837@nixpkgs.nixlore.dev> <61837.patch.890916d817c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61837#discussion_r319771887
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/microwindows/default.nix b/pkgs/servers/microwindows/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +      patchelf \
> +      --replace-needed /build/source/src/lib/libnano-X.so "$out/lib/libnano-X.so" \
> +      --replace-needed /build/source/src/lib/libmwin.so "$out/lib/libmwin.so" \
> +      {} \;
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "a small graphical windowing system";

> Don’t include a period at the end. Don’t include newline characters. Capitalise the first character. For brevity, don’t repeat the name of package — just describe what it does.
