From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.idea-community: add darwin support
Date: Mon, 23 Sep 2019 08:58:27 +0000
Message-ID: <64467.rc327008545@nixpkgs.nixlore.dev>
In-Reply-To: <64467.patch.01f0c10ba229@nixpkgs.nixlore.dev>
References: <64467@nixpkgs.nixlore.dev> <64467.patch.01f0c10ba229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64467#discussion_r327008545
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/common.nix b/pkgs/applications/editors/jetbrains/common.nix
> @@ -63,7 +63,7 @@ with stdenv; lib.makeOverridable mkDerivation rec {
>      item=${desktopItem}
>  
>      makeWrapper "$out/$name/bin/${loName}.sh" "$out/bin/${execName}" \
> -      --prefix PATH : "$out/libexec/${name}:${stdenv.lib.makeBinPath [ jdk coreutils gnugrep which git ]}" \
> +      --prefix PATH : "$out/libexec/${name}:${jdk}/jdk/Contents/Home/bin:${stdenv.lib.makeBinPath [ jdk coreutils gnugrep which git ]}" \

```suggestion
      --prefix PATH : "$out/libexec/${name}:${optionalString (!stdenv.isDarwin) "${jdk}/jdk/Contents/Home/bin"}:${stdenv.lib.makeBinPath [ jdk coreutils gnugrep which git ]}" \
```
