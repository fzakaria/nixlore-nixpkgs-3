From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] erlang: refactor: build packages per Erlang/OTP version.
Date: Mon, 26 Jun 2017 07:49:12 +0000
Message-ID: <26668.rc123945785@nixpkgs.nixlore.dev>
In-Reply-To: <26668.rc123639955@nixpkgs.nixlore.dev>
References: <26668@nixpkgs.nixlore.dev> <26668.rc123639955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26668#discussion_r123945785
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/default.nix b/pkgs/development/beam-modules/default.nix
> @@ -1,16 +1,53 @@
> [...]
> +        hex = callPackage ./hex {};
> +        webdriver = callPackage ./webdriver {};
> +
> +        hex2nix = callPackage ../tools/erlang/hex2nix {};
> +        cuter = callPackage ../tools/erlang/cuter {};
> +        relxExe = callPackage ../tools/erlang/relx-exe {};
> +      };
> +in fix' (extends overrides packages)

> Thank you for deep explanation

Sure thing -- thanks for the work on BEAM support :smile: 

> do you have any idea why makeOverridable does not have documentation?

Probably just oversight. I've opened a #26869 to (hopefully soon) resolve this.
