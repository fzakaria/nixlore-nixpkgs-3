From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qpaeq: init at 13.0
Date: Fri, 27 Dec 2019 05:26:08 +0000
Message-ID: <76321.rc361584403@nixpkgs.nixlore.dev>
In-Reply-To: <76321.patch.674efe45ddd8@nixpkgs.nixlore.dev>
References: <76321@nixpkgs.nixlore.dev> <76321.patch.674efe45ddd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76321#discussion_r361584403
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
> @@ -108,7 +108,10 @@ stdenv.mkDerivation rec {
>      rm -rf $out/{bin,share,etc,lib/{pulse-*,systemd}}
>      sed 's|-lltdl|-L${libtool.lib}/lib -lltdl|' -i $out/lib/pulseaudio/libpulsecore-${version}.la
>    ''
> -    + ''moveToOutput lib/cmake "$dev" '';
> +    + ''
> +    moveToOutput lib/cmake "$dev"
> +    rm -f $out/bin/qpaeq # this is packaged by the "qpaeq" package now, because of missing deps

Is not non-force  removal enough?

```suggestion
    rm $out/bin/qpaeq # this is packaged by the "qpaeq" package now, because of missing deps
```
