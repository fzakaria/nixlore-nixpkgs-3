From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme.sh: use iproute on linux and netstat elsewhere
Date: Sat, 27 Apr 2019 05:57:32 +0000
Message-ID: <60258.rc279144508@nixpkgs.nixlore.dev>
In-Reply-To: <60258.rc279140518@nixpkgs.nixlore.dev>
References: <60258@nixpkgs.nixlore.dev> <60258.rc279140518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60258#discussion_r279144508
X-GitHub-Login: thefloweringash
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

Looking at the [original code][], it prefers `ss` if available, and falls back to sniffing for netstat versions by parsing help strings. In this case I would prefer to provide `ss` via iproute if available, and netstat otherwise. (PR updated)

[original code]: https://github.com/Neilpang/acme.sh/blob/f62a4a0c0ccf6cd73b5746dd8b8790ce3c512833/acme.sh#L1182-L1214
