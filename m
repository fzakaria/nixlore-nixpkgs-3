From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Erlang/OTP 22
Date: Sat, 22 Jun 2019 09:46:57 +0000
Message-ID: <63296.rc296440492@nixpkgs.nixlore.dev>
In-Reply-To: <63296.patch.19c29796771f@nixpkgs.nixlore.dev>
References: <63296@nixpkgs.nixlore.dev> <63296.patch.19c29796771f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63296#discussion_r296440492
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/R22.nix b/pkgs/development/interpreters/erlang/R22.nix
> @@ -0,0 +1,11 @@
> [...]
> +
> +mkDerivation rec {
> +  version = "22.0.4";
> +  sha256 = "1aqkhd6nwdn4xp5yz02zbymd4x8ij8fjw9ji8kh860n1a513k9ai";
> +
> +  prePatch = ''
> +    substituteInPlace make/configure.in --replace '`sw_vers -productVersion`' '10.10'
> +    substituteInPlace erts/configure.in --replace '-Wl,-no_weak_imports' ""

A small extra fixup for the darwin build.
