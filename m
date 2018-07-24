From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doing: init at 1.0.10pre
Date: Tue, 24 Jul 2018 04:28:43 +0000
Message-ID: <44034.rc204620759@nixpkgs.nixlore.dev>
In-Reply-To: <44034.patch.3f380777c649@nixpkgs.nixlore.dev>
References: <44034@nixpkgs.nixlore.dev> <44034.patch.3f380777c649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44034#discussion_r204620759
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/doing/default.nix b/pkgs/applications/misc/doing/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, bundlerEnv, ruby
> +}:
> +
> +# Bundix:
> +# nix-shell -p bundix zlib
> +bundlerEnv rec {
> +  name = pname + "-" + version;

This line can be removed because `bundlerEnv` will handle it.
