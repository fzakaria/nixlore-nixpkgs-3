From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wireguard-go: init at 0.0.20180514
Date: Sat, 19 May 2018 09:39:31 +0000
Message-ID: <40758.rc189430179@nixpkgs.nixlore.dev>
In-Reply-To: <40758.rc189429550@nixpkgs.nixlore.dev>
References: <40758@nixpkgs.nixlore.dev> <40758.rc189429550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40758#discussion_r189430179
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wireguard-go/default.nix b/pkgs/tools/networking/wireguard-go/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    find . -name '*.go' -exec sed -i '/import (/,/)/s@"./@"${goPackagePath}/@' {} \;
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Userspace Go implementation of WireGuard";
> +    homepage = https://git.zx2c4.com/wireguard-go/about/;
> +    license = licenses.gpl2;
> +    platforms = with platforms; linux ++ darwin ++ windows;

I’m not sure what to make of this. It sets some default platforms for those who are lazy, but we want Windows as well, don’t we? I mean, wireguard-go explicitly supports windows and the fact that `go` in `nixpkgs` does not is, well, a separate matter...
