From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-crypt: include man pages in output
Date: Tue, 16 Jul 2019 18:59:40 +0000
Message-ID: <64936.rc304070776@nixpkgs.nixlore.dev>
In-Reply-To: <64936.patch.1e9373cb594c@nixpkgs.nixlore.dev>
References: <64936@nixpkgs.nixlore.dev> <64936.patch.1e9373cb594c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64936#discussion_r304070776
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-crypt/default.nix b/pkgs/applications/version-management/git-and-tools/git-crypt/default.nix
> @@ -20,7 +22,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    installPhase = ''
> -    make install PREFIX=$out
> +    make ENABLE_MAN=yes install PREFIX=$out

This can probably be refactored completely like

```nix
makeFlags = [
  "PREFIX=${placeholder ''out''}"
];
 
installFlags = [ 
  "ENABLE_MAN=yes"
];

postFixup = ''
  wrapProgram $out/bin/* --prefix PATH : $out/bin:${git}/bin:${gnupg}/bin
'';
```

I'm also not sure you can glob like this with `wrapProgram`.
