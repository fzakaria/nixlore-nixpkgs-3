From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: init at 0.96-33
Date: Tue, 17 Mar 2020 06:01:48 +0000
Message-ID: <82537.rc393459939@nixpkgs.nixlore.dev>
In-Reply-To: <82537.rc393439479@nixpkgs.nixlore.dev>
References: <82537@nixpkgs.nixlore.dev> <82537.rc393439479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82537#discussion_r393459939
X-GitHub-Login: danderson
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

You're right, it's the marketing-ish tagline of the github repo.

How about: "The node agent for Tailscale, a mesh VPN built on WireGuard" ?

Combined with the website to find out more, that seems to be enough signposting for someone trying to figure out if they want this, wdyt?
