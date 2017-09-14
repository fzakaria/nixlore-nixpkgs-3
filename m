From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arelle: add py3to2 as a buildInput
Date: Thu, 14 Sep 2017 20:27:24 +0000
Message-ID: <29388.rc139002568@nixpkgs.nixlore.dev>
In-Reply-To: <29388.rc138987024@nixpkgs.nixlore.dev>
References: <29388@nixpkgs.nixlore.dev> <29388.rc138987024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29388#discussion_r139002568
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -99,6 +99,8 @@ in {
>  
>    acoustics = callPackage ../development/python-modules/acoustics { };
>  
> +  py3to2 = callPackage ../development/python-modules/3to2 { };
> +  # Left for backwards compatibility
>    "3to2" = callPackage ../development/python-modules/3to2 { };

I tried that, but that attr set doesn't have rec, so it failed. Pretty sure I shouldn't add rec to the top level python packages attr set. Any other suggestions?
