From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptsetup: make systemd token modules discoverable
Date: Thu, 18 Jun 2026 12:24:28 +0000
Message-ID: <487497.rc3435726584@nixpkgs.nixlore.dev>
In-Reply-To: <487497@nixpkgs.nixlore.dev>
References: <487497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487497#discussion_r3435726584
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260618122428.DPsgvDGq6U6XqvSR3O49qYku8xf8INYvT4FWQBhLxkM@z>

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -16,6 +16,13 @@ let
>    kernelPackages = config.boot.kernelPackages;
>    defaultPrio = (mkOptionDefault { }).priority;
>  
> +  # Traditional initrd systems should use the version unrelated to systemd.
> +  cryptsetup =

Seems like unneeded complication.  The old initrd is on its way out
