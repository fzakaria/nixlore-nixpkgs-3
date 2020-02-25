From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/10]_netpbm:_10.82.01_=E2=86=92_10.89.1?=
Date: Tue, 25 Feb 2020 23:48:37 +0000
Message-ID: <81063.rc384196725@nixpkgs.nixlore.dev>
In-Reply-To: <81063.patch.7566c09a0ccc@nixpkgs.nixlore.dev>
References: <81063@nixpkgs.nixlore.dev> <81063.patch.7566c09a0ccc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81063#discussion_r384196725
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/netpbm/default.nix b/pkgs/tools/graphics/netpbm/default.nix
> @@ -59,12 +97,18 @@ stdenv.mkDerivation {
>      for prog in ppmquant; do
>          wrapProgram "$out/bin/$prog" --prefix PATH : "$out/bin"
>      done
> +
> +    moveToOutput bin "''${!outputBin}"

Is there a better way?
