From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bfd, opcodes: Init separate derivations for binutils libraries
Date: Fri, 10 Nov 2017 23:45:32 +0000
Message-ID: <30484.rc150361510@nixpkgs.nixlore.dev>
In-Reply-To: <30484.patch.f8741c38cd54@nixpkgs.nixlore.dev>
References: <30484@nixpkgs.nixlore.dev> <30484.patch.f8741c38cd54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30484#discussion_r150361510
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7659,8 +7659,6 @@ with pkgs;
>      inherit (gnu) mig;
>    };
>  
> -  gdb-multitarget = lowPrio (gdb.override { multitarget = true; });

This probably warrants an alias in `top-level/aliases.nix`.
