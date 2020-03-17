From: "martinbaillie" <martinbaillie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: init at 0.96-33
Date: Tue, 17 Mar 2020 09:15:52 +0000
Message-ID: <82537.rc393537344@nixpkgs.nixlore.dev>
In-Reply-To: <82537.rc393439479@nixpkgs.nixlore.dev>
References: <82537@nixpkgs.nixlore.dev> <82537.rc393439479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82537#discussion_r393537344
X-GitHub-Login: martinbaillie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    wrapProgram $out/bin/tailscaled --prefix PATH : ${
> +      lib.makeBinPath [ iproute iptables ]
> +    }
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://tailscale.com";
> +    description = "The easiest, most secure way to use WireGuard and 2FA";

Updated.
