From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Tue, 17 Nov 2020 02:56:57 +0000
Message-ID: <64319.rc524852846@nixpkgs.nixlore.dev>
In-Reply-To: <64319.rc524442804@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.rc524442804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r524852846
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +  # If set to false, the output will include extra files for using Cling as a library.
> +  standalone ? false
> +}:
> +
> +let
> +  # For using cling as a library (i.e. with xeus-cling)
> +  clingFull = clangStdenv.mkDerivation rec {
> +    name = "cling";

Done (with version `0.7`)
