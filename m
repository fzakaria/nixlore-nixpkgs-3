From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: init at 0.96-33
Date: Tue, 17 Mar 2020 06:11:47 +0000
Message-ID: <82537.rc393462468@nixpkgs.nixlore.dev>
In-Reply-To: <82537.rc393439926@nixpkgs.nixlore.dev>
References: <82537@nixpkgs.nixlore.dev> <82537.rc393439926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82537#discussion_r393462468
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    }
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://tailscale.com";
> +    description = "The easiest, most secure way to use WireGuard and 2FA";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ danderson mbaillie ];

@martinbaillie I believe `platforms.linux` does what we want for now. Tailscale should work on all the CPU architectures that Nix on linux supports. We could add darwin in the next couple weeks, but I'm not sure it makes sense outside of NixOS.
