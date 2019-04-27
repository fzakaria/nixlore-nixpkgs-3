From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme.sh: use iproute on linux and netstat elsewhere
Date: Sat, 27 Apr 2019 02:39:36 +0000
Message-ID: <60258.rc279140518@nixpkgs.nixlore.dev>
In-Reply-To: <60258.patch.a219e5350469@nixpkgs.nixlore.dev>
References: <60258@nixpkgs.nixlore.dev> <60258.patch.a219e5350469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60258#discussion_r279140518
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/acme.sh/default.nix b/pkgs/tools/admin/acme.sh/default.nix
> @@ -16,7 +16,9 @@ stdenv.mkDerivation rec {
>      mkdir -p $out $out/bin $out/libexec
>      cp -R $src/* $_
>      makeWrapper $out/libexec/acme.sh $out/bin/acme.sh \
> -      --prefix PATH : "${lib.makeBinPath [ socat openssl curl iproute ]}"
> +      --prefix PATH : "${lib.makeBinPath (
> +        [ socat openssl curl ] ++ lib.optional stdenv.isLinux iproute

Can you instead use "unixtools.netstat" here? This is provided for both linux and darwin.
