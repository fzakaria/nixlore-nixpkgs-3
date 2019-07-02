From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yder: init at 1.4.5
Date: Tue, 02 Jul 2019 19:11:38 +0000
Message-ID: <64156.rc299641508@nixpkgs.nixlore.dev>
In-Reply-To: <64156.patch.890c64aef4bc@nixpkgs.nixlore.dev>
References: <64156@nixpkgs.nixlore.dev> <64156.patch.890c64aef4bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64156#discussion_r299641508
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/yder/default.nix b/pkgs/development/libraries/yder/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    export LD_LIBRARY_PATH="$(pwd):$LD_LIBRARY_PATH"
> +  '';
> +
> +  meta = {
> +    description = "Logging library for C applications";
> +    homepage = "https://github.com/babelouest/yder";
> +    license = stdenv.lib.licenses.lgpl21;
> +    maintainers = with stdenv.lib.maintainers; [ johnazoidberg ];

Since the packages relies on `systemd` it should set `platforms` to `linux` only.
