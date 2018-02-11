From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mnemosyne: 2.3.2 -> 2.6
Date: Sun, 11 Feb 2018 07:40:23 +0000
Message-ID: <32799.rc167423878@nixpkgs.nixlore.dev>
In-Reply-To: <32799.patch.d440ffab7d86@nixpkgs.nixlore.dev>
References: <32799@nixpkgs.nixlore.dev> <32799.patch.d440ffab7d86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32799#discussion_r167423878
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mnemosyne/default.nix b/pkgs/games/mnemosyne/default.nix
> @@ -1,30 +1,47 @@
> [...]
> +buildPythonApplication rec {
> +  pname = "mnemosyne";
> +  version = "2.6";
> +
>    src = fetchurl {
> -    url    = "http://sourceforge.net/projects/mnemosyne-proj/files/mnemosyne/${name}/Mnemosyne-${version}.tar.gz";
> -    sha256 = "0jkrw45i4v24p6xyq94z7rz5948h7f5dspgs5mcdaslnlp2accfp";
> +    url    = "http://sourceforge.net/projects/mnemosyne-proj/files/mnemosyne/${pname}-${version}/Mnemosyne-${version}.tar.gz";

can you use `mirror://sourceforge`?
