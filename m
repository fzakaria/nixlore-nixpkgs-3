From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-brother-hl3140cw: init at 1.1.4-0
Date: Sun, 24 Feb 2019 18:11:08 +0000
Message-ID: <55664.rc259633075@nixpkgs.nixlore.dev>
In-Reply-To: <55664.patch.2124b002c672@nixpkgs.nixlore.dev>
References: <55664@nixpkgs.nixlore.dev> <55664.patch.2124b002c672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55664#discussion_r259633075
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/hl3140cw/default.nix b/pkgs/misc/cups/drivers/hl3140cw/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  url = "https://support.brother.com/g/b/files/dlf/dlf007068/hl3140cwlpr-1.1.2-1.i386.deb";
> +  sha256 = "601f392b52ed7080f71b780181823bb8f6abfd0591146b452ba1f23e21f9f865";
> +};
> +  in
> +stdenv.mkDerivation {
> +  name = "cups-brother-hl3140cw";
> +
> +  srcs = [ lprdeb cupssrc cupsdeb ];

Pretty sure you don't need to set this attribute at all (try it without).
