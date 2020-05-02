From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doas: init
Date: Sat, 02 May 2020 19:06:10 +0000
Message-ID: <86488.rc418995520@nixpkgs.nixlore.dev>
In-Reply-To: <86488.rc418945958@nixpkgs.nixlore.dev>
References: <86488@nixpkgs.nixlore.dev> <86488.rc418945958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86488#discussion_r418995520
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/doas.nix b/nixos/modules/security/doas.nix
> @@ -0,0 +1,266 @@
> [...]
> +
> +    environment.systemPackages = [
> +      doas
> +    ];
> +
> +    security.pam.services.doas = {
> +      allowNullPassword = true;
> +      sshAgentAuth = true;

Ok! Let's default to the same value as `sudo`, it's probably the least surprising alternative.
