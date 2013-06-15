From: "craff" <craff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kerberos in openssh
Date: Sat, 15 Jun 2013 11:47:12 +0000
Message-ID: <627.c19495313@nixpkgs.nixlore.dev>
In-Reply-To: <627@nixpkgs.nixlore.dev>
References: <627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/627#issuecomment-19495313
X-GitHub-Login: craff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, Jun 15, 2013 at 04:36:27AM -0700, Peter Simons wrote:

>    The way to do this is to create a file ~/.nixpkgs/config.nix that contains
>    something like this:
> 
>  {
>    packageOverrides = pkgs:
>    {
>      openssh = pkgs.openssh.override { withKerberos = true; };
>    }
>  }
> 
>    or even
> 
>  {
>    packageOverrides = pkgs:
>    {
>      openssh = pkgs.appendToName "with-kerberos" (pkgs.openssh.override { withKerberos = true; });
>    }
>  }
> 
>    The path of that file is determined by the environment variable
>    $NIXPKGS_CONFIG.
> 
>    -
>    Reply to this email directly or view it on GitHub.

But is the a system wide (for all user) equivalent to  ~/.nixpkgs/config.nix.
I found nothing in /etc/nix or /etc/nixos. 

openssh being a server, It is there I would like to enable openssh with kerberos.

Thanks,
Christophe
