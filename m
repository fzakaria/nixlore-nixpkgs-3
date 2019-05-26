From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add `StateDirectory` for fprintd
Date: Sun, 26 May 2019 17:19:42 +0000
Message-ID: <62088.rc287607131@nixpkgs.nixlore.dev>
In-Reply-To: <62088.rc287605908@nixpkgs.nixlore.dev>
References: <62088@nixpkgs.nixlore.dev> <62088.rc287605908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62088#discussion_r287607131
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fprintd.nix b/nixos/modules/services/security/fprintd.nix
> @@ -50,6 +50,14 @@ in
>  
>      systemd.packages = [ cfg.package ];
>  
> +    # The upstream unit does not use StateDirectory, so will
> +    # fail if the directory it needs is not present. Should be

Yeah I found out about this too recently, seems that systemd can merge multiple unit files at runtime.
