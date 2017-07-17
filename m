From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Mon, 17 Jul 2017 07:53:26 +0000
Message-ID: <24986.rc127648214@nixpkgs.nixlore.dev>
In-Reply-To: <24986.patch.58b281c3fbd9@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev> <24986.patch.58b281c3fbd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#discussion_r127648214
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/onboard/default.nix b/pkgs/applications/misc/onboard/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +, libudev
> +, hunspell
> +, isocodes
> +, pkgconfig
> +, xorg
> +, libxkbcommon
> +, python3
> +, python35Packages

This is wrong. Either pass in `pythonX` and use `pythonX.pkgs` or pass in `pythonXPackages`. If you pass in both you have the risk they're not the same set. This is exactly what happens here, because `python3` is an alias `python36`.
