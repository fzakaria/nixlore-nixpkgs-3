From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] atari800: 4.0.0 -> 4.2.0
Date: Mon, 06 Apr 2020 05:11:50 +0000
Message-ID: <83821.rc403833073@nixpkgs.nixlore.dev>
In-Reply-To: <83821.patch.1eb523b5d048@nixpkgs.nixlore.dev>
References: <83821@nixpkgs.nixlore.dev> <83821.patch.1eb523b5d048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83821#discussion_r403833073
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/atari800/default.nix b/pkgs/misc/emulators/atari800/default.nix
> @@ -1,16 +1,20 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "mirror://sourceforge/atari800/atari800/${version}/${pname}-${version}.tar.gz";
> -    sha256 = "1dcynsf8i52y7zyg62bkbhl3rdd22ss95zs2s9jm4y5jvn4vks88";
> +  src = fetchFromGitHub {
> +    owner = "atari800";
> +    repo = "atari800";
> +    rev = "ATARI800_4_2_0";

can we parameterize this by the version number by replacing the periods with underscores?
