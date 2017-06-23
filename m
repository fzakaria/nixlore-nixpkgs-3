From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] erlang: refactor: build packages per Erlang/OTP version.
Date: Fri, 23 Jun 2017 06:21:31 +0000
Message-ID: <26668.rc123679244@nixpkgs.nixlore.dev>
In-Reply-To: <26668.rc123639955@nixpkgs.nixlore.dev>
References: <26668@nixpkgs.nixlore.dev> <26668.rc123639955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26668#discussion_r123679244
X-GitHub-Login: gleber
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

Thank you for deep explanation, I am new to Nixpkgs so this kind of tribal knowledge is really hard for me to come by. I will include the suggested change into next PR.

A quick question: do you have any idea why `makeOverridable` does not have documentation? I could not find it neither in the code neither in the docs. Now, give that there are two distinct mechanisms which should be used for different situations, a documentation explaining both would be very useful.
