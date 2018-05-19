From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wireguard-go: init at 0.0.20180514
Date: Sat, 19 May 2018 11:20:40 +0000
Message-ID: <40758.rc189432157@nixpkgs.nixlore.dev>
In-Reply-To: <40758.rc189431591@nixpkgs.nixlore.dev>
References: <40758@nixpkgs.nixlore.dev> <40758.rc189431591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40758#discussion_r189432157
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wireguard-go/default.nix b/pkgs/tools/networking/wireguard-go/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    # Replace local imports so that go tools do not trip on them
> +    find . -name '*.go' -exec sed -i '/import (/,/)/s@"./@"${goPackagePath}/@' {} \;
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Userspace Go implementation of WireGuard";
> +    homepage = https://git.zx2c4.com/wireguard-go/about/;
> +    license = licenses.gpl2;

I can’t promise anything, but now that I think of it, well, yes, I guess I’ll be using it anyway, so I can.
