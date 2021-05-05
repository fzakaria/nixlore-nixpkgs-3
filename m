From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add J-Link binary package for embedded debugging
Date: Wed, 05 May 2021 00:01:19 +0000
Message-ID: <80990.rc626183473@nixpkgs.nixlore.dev>
In-Reply-To: <80990.patch.1da0ca7b8013@nixpkgs.nixlore.dev>
References: <80990@nixpkgs.nixlore.dev> <80990.patch.1da0ca7b8013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80990#discussion_r626183473
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jlink/default.nix b/pkgs/development/tools/jlink/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    i686-linux   = "i386";
> +    armv7l-linux = "arm";
> +  }.${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
> +
> +  sha256 = {
> +    x86_64-linux = "0vc7x6kjs92p6qdsn2lazmvlw7npz1z7r9ipj85wd123m7hgwnmg";
> +    i686-linux   = "01qm56jyac3mzjny1z5lynik8y4hqrfq93n8119mvj6d4xiknv8y";
> +    armv7l-linux = "03l2zkfjw7z6j6nsdw6j4nxxzh8mgby8qrc179qjcajbdr3hmbr7";

Misses the `aarch64-linux` release, which has much better binary cache support.
