From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd: separate key generation into another service
Date: Wed, 19 Oct 2016 07:07:05 +0000
Message-ID: <19635.rc84007909@nixpkgs.nixlore.dev>
In-Reply-To: <19635.patch.1a74eedd074f@nixpkgs.nixlore.dev>
References: <19635@nixpkgs.nixlore.dev> <19635.patch.1a74eedd074f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19635#discussion_r84007909
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -272,6 +274,7 @@ in
>                  KillMode = "process";
>                } // (if cfg.startWhenNeeded then {
>                  StandardInput = "socket";
> +                StandardError = "journal";

Does this also suppress other error message, which should  be not redirected?
