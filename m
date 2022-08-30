From: "eigengrau" <eigengrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using nerd-fonts to patch arbitrary fonts
Date: Tue, 30 Aug 2022 06:11:13 +0000
Message-ID: <44329.c1231189572@nixpkgs.nixlore.dev>
In-Reply-To: <44329@nixpkgs.nixlore.dev>
References: <44329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44329#issuecomment-1231189572
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m currently using:

```nix
{ nerd-font-patcher, stdenv }:
font:
stdenv.mkDerivation {
  name = "${font.name}-nerd-font-patched";
  src = font;
  nativeBuildInputs = [ nerd-font-patcher ];
  buildPhase = ''
    find -name \*.ttf -o -name \*.otf -exec nerd-font-patcher -c {} \;
  '';
  installPhase = "cp -a . $out";
}
```

But I guess it would be nice to have something built into nixpkgs.
