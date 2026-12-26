From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.skytemple-files: fix build
Date: Sat, 26 Dec 2026 23:22:27 +0000
Message-ID: <607796.rc5063424193@nixpkgs.nixlore.dev>
In-Reply-To: <607796.patch.f3cb7fcbe79d@nixpkgs.nixlore.dev>
References: <607796@nixpkgs.nixlore.dev> <607796.patch.f3cb7fcbe79d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607796#discussion_r5063424193
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226232227.mrSnPN1Zff8MQk7mSUWbYKct-ddAUaC_VAFZKZeL1_s@z>

> diff --git a/pkgs/development/python-modules/skytemple-files/default.nix b/pkgs/development/python-modules/skytemple-files/default.nix
> @@ -46,6 +47,19 @@ buildPythonPackage (finalAttrs: {
>      hash = "sha256-s7r6wS7H19+is3CFr+dLaTiq0N/gaO/8IFknmr+OAJk=";
>    };
>  
> +  patches = [
> +    # Fix compatibility with Pillow 13, pending upstream inclusion:
> +    # https://github.com/SkyTemple/skytemple-files/pull/593

PR is in draft, and unmerged, looking at it, maybe we can do smaller patch and vendor it, or a bunch of substituteInPlace
