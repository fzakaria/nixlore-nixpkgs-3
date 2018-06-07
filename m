From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] odpic: init at 2.3.2
Date: Thu, 07 Jun 2018 01:26:19 +0000
Message-ID: <41354.rc193604298@nixpkgs.nixlore.dev>
In-Reply-To: <41354.patch.f4434bef8bb2@nixpkgs.nixlore.dev>
References: <41354@nixpkgs.nixlore.dev> <41354.patch.f4434bef8bb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41354#discussion_r193604298
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/odpic/default.nix b/pkgs/development/libraries/odpic/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  buildInputs = [ libaio oracle-instantclient ];
> +
> +  libPath = stdenv.lib.makeLibraryPath
> +    [ oracle-instantclient ];
> +
> +  dontPatchELF = true;
> +  installPhase = ''

We should be able to reuse the "install" phase by setting prefix correctly:

 https://github.com/oracle/odpi/blob/master/Makefile#L23
