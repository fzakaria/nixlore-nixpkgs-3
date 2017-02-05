From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mwprocapture: init at 1.2.3269
Date: Sun, 05 Feb 2017 06:27:14 +0000
Message-ID: <22160.rc99482335@nixpkgs.nixlore.dev>
In-Reply-To: <22160.rc99467126@nixpkgs.nixlore.dev>
References: <22160@nixpkgs.nixlore.dev> <22160.rc99467126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22160#discussion_r99482335
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mwprocapture/default.nix b/pkgs/os-specific/linux/mwprocapture/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +assert stdenv.lib.versionAtLeast kernel.version "3.2.0";
> +
> +# this package currently only supports x86 and x86_64, as I have no ARM device to test on
> +assert (stdenv.system == "x86_64-linux") || (stdenv.system == "i686-linux");
> +
> +let
> +  bits =
> +  if stdenv.system == "x86_64-linux" then "64"

thanks for pointing that out!
