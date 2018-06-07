From: "mulderr" <mulderr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] odpic: init at 2.3.2
Date: Thu, 07 Jun 2018 15:01:12 +0000
Message-ID: <41354.rc193779858@nixpkgs.nixlore.dev>
In-Reply-To: <41354.rc193604298@nixpkgs.nixlore.dev>
References: <41354@nixpkgs.nixlore.dev> <41354.rc193604298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41354#discussion_r193779858
X-GitHub-Login: mulderr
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

I'd like to point out that 2.3.2 didn't even have an install target ;) Good call though. I'll update this to 2.4.0.
