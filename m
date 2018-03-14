From: "limeytexan" <limeytexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.PkgConfig: init at 0.19026
Date: Wed, 14 Mar 2018 10:28:18 +0000
Message-ID: <36859.c372973990@nixpkgs.nixlore.dev>
In-Reply-To: <36859@nixpkgs.nixlore.dev>
References: <36859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36859#issuecomment-372973990
X-GitHub-Login: limeytexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hadn't seen that in the nixpkgs manual, but now I do - I'll use this from
now on.

Many thanks for the pointer!
--
- Michael

On Mon, Mar 12, 2018 at 4:16 PM, Robert Helgesson <notifications@github.com>
wrote:

> For Perl packages I suggest using the nix-generate-from-cpan command. For
> example, nix-generate-from-cpan -m limeytexan PkgConfig gives the package
>
>   PkgConfig = buildPerlPackage rec {
>     name = "PkgConfig-0.19026";
>     src = fetchurl {
>       url = "mirror://cpan/authors/id/P/PL/PLICEASE/${name}.tar.gz";
>       sha256 = "5cb6e934d29dd93e04c2fa779f4b7e51361edaf56957b47a232017a4bb7e922c";
>     };
>     meta = {
>       homepage = https://metacpan.org/pod/PkgConfig;
>       description = "Pure-Perl Core-Only replacement for pkg-config";
>       license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
>       maintainers = [ maintainers.limeytexan ];
>     };
>   };
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/36859#issuecomment-372367981>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AiwngsIc0GjHfcW90OFPuK0Ca-3KcHlqks5tdp9FgaJpZM4SmjEL>
> .
>
