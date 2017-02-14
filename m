From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdr: init at 4.2.0
Date: Tue, 14 Feb 2017 00:45:31 +0000
Message-ID: <22770.rc100936535@nixpkgs.nixlore.dev>
In-Reply-To: <22770.rc100935577@nixpkgs.nixlore.dev>
References: <22770@nixpkgs.nixlore.dev> <22770.rc100935577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22770#discussion_r100936535
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/programming/fdr/default.nix b/pkgs/applications/science/programming/fdr/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    patchelf --set-rpath "${stdenv.lib.makeLibraryPath (libs ++ [ "$out" ])}" \
> +      "$out/lib/libprocess_compiler.so"
> +    patchelf --set-rpath "${stdenv.lib.makeLibraryPath (libs ++ [ "$out" ])}" \
> +      "$out/lib/librefines_gui.so"
> +    patchelf --set-rpath "${stdenv.lib.makeLibraryPath (libs ++ [ "$out" ])}" \
> +      "$out/lib/librefines_licensing.so"
> +    patchelf --set-rpath "${stdenv.lib.makeLibraryPath (libs ++ [ "$out" ])}" \
> +      "$out/lib/libboost_date_time.so.1.60.0"

If I do that, there is a version mismatch with the packaged libstdc++.so.6 - I did try for a while, but I couldn't get it to work
