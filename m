From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chase: init at 0.5.2
Date: Tue, 03 Jan 2017 23:00:00 +0000
Message-ID: <21590.rc94502212@nixpkgs.nixlore.dev>
In-Reply-To: <21590.patch.68a6c47c0998@nixpkgs.nixlore.dev>
References: <21590@nixpkgs.nixlore.dev> <21590.patch.68a6c47c0998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21590#discussion_r94502212
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/chase/default.nix b/pkgs/tools/system/chase/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    sha256 = "68d95c2d4dc45553b75790fcea4413b7204a2618dff148116ca9bdb0310d737f";
> +  };
> +
> +  doCheck = true;
> +  makeFlags = [ "-e" ];
> +  makeFlagsArray="LIBS=-lgc";
> +
> +  meta = {

you could use `meta = with stdenv.lib;` here so you don't need the full qualified attributes anymore
