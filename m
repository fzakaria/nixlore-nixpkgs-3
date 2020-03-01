From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: Patch config.nix.in to reference host platform binaries
Date: Sun, 01 Mar 2020 06:17:29 +0000
Message-ID: <81317.rc386080715@nixpkgs.nixlore.dev>
In-Reply-To: <81317.patch.3b72c55fc5af@nixpkgs.nixlore.dev>
References: <81317@nixpkgs.nixlore.dev> <81317.patch.3b72c55fc5af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81317#discussion_r386080715
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -64,17 +65,29 @@ common =
>        preConfigure =
>          # Copy libboost_context so we don't get all of Boost in our closure.
>          # https://github.com/NixOS/nixpkgs/issues/45462
> -        if is20 then ''
> +	lib.optionalString is20 ''

this still doesn't look properly indented.
