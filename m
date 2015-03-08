From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnupg package does not provide gpg program
Date: Sun, 08 Mar 2015 01:54:12 +0000
Message-ID: <6706.c77727834@nixpkgs.nixlore.dev>
In-Reply-To: <6706@nixpkgs.nixlore.dev>
References: <6706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6706#issuecomment-77727834
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because there are multiple derivations called gnupg. Any 2.x gnupg
provides only thr gpg2 binary while gnupg 1.4 provides gpg. Gnupg1compat
provides gpg2 as gpg.
On Mar 7, 2015 5:28 PM, "anderspapitto" notifications@github.com wrote:

> despite the bash hook suggesting that it should.
> 
> [anders@gurney:~] $ gpg
> The program ‘gpg’ is currently not installed. It is provided by
> several packages. You can install it by typing one of the following:
>   nix-env -i gnupg
>   nix-env -i gnupg1compat
> [anders@gurney:~] $ nix-env -i gnupg
> installing ‘gnupg-2.1.2’
> [anders@gurney:~] $ gpg
> The program ‘gpg’ is currently not installed. It is provided by
> several packages. You can install it by typing one of the following:
>   nix-env -i gnupg
>   nix-env -i gnupg1compat
> [anders@gurney:~] $ nix-env -e gnupg
> uninstalling ‘gnupg-2.1.2’
> [anders@gurney:~] $ nix-env -i gnupg1compat
> installing ‘gnupg1compat-0’
> [anders@gurney:~] $ gpg
> gpg: Go ahead and type your message ...
> ^C
> gpg: signal Interrupt caught ... exiting
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/6706.
