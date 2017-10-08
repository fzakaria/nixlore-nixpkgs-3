From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix coreclr and upgrade to 2.0.0
Date: Sun, 08 Oct 2017 14:47:00 +0000
Message-ID: <30156.rc143356601@nixpkgs.nixlore.dev>
In-Reply-To: <30156.rc143281807@nixpkgs.nixlore.dev>
References: <30156@nixpkgs.nixlore.dev> <30156.rc143281807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30156#discussion_r143356601
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/coreclr/default.nix b/pkgs/development/compilers/coreclr/default.nix
> @@ -41,67 +41,43 @@ stdenv.mkDerivation rec {
> [...]
> +  meta = with stdenv.lib; {
>      homepage = http://dotnet.github.io/core/;
>      description = ".NET is a general purpose development platform";
>      platforms = [ "x86_64-linux" ];
> -    maintainers = with stdenv.lib.maintainers; [ obadz ];
> -    license = stdenv.lib.licenses.mit;
> -    broken = true; # CoreCLR has proven to be very difficult to package. PRs welcome if someone wants to shave that yak.
> +    maintainers = with maintainers; [ obadz ];

@copumpkin: no, feel free to remove me. Cheers.
