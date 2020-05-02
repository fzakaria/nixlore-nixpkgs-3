From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doas: init
Date: Sat, 02 May 2020 17:07:53 +0000
Message-ID: <86488.rc418982628@nixpkgs.nixlore.dev>
In-Reply-To: <86488.rc418945958@nixpkgs.nixlore.dev>
References: <86488@nixpkgs.nixlore.dev> <86488.rc418945958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86488#discussion_r418982628
X-GitHub-Login: cole-h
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

I pushed a commit removing this, but then went back and noticed that the `sudo` module [does indeed set `sshAgentAuth` to true](https://github.com/NixOS/nixpkgs/blob/cb1f1b42602a2655df69d7690f428b4d8467901a/nixos/modules/security/sudo.nix#L215)... Thoughts?
