From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compilation regression due to ccCross
Date: Sun, 25 Jan 2015 08:03:55 +0000
Message-ID: <5944.c71359160@nixpkgs.nixlore.dev>
In-Reply-To: <5944@nixpkgs.nixlore.dev>
References: <5944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5944#issuecomment-71359160
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not quite a fix, more of a workaround. Since we became compiler agnostic in
our naming, I think it would be best to rename all gccCross to ccCross.

On Sun, Jan 25, 2015, 2:09 AM Ambroz Bizjak notifications@github.com
wrote:

> This seems to fix the issue (through there are other problems with cross
> compiling):
> 
> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> index 6d8ca55..1f0d728 100644
> --- a/pkgs/stdenv/adapters.nix
> +++ b/pkgs/stdenv/adapters.nix
> @@ -114,6 +114,7 @@ rec {
>          };
>      } // {
>        inherit cross gccCross binutilsCross;
> -      ccCross = gccCross;
>    };
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/5944#issuecomment-71345587.
