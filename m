From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RDY] init gpg python bindings + Alot: 0.5.1 -> 0.7.0
Date: Tue, 27 Mar 2018 02:29:27 +0000
Message-ID: <30429.rc177290751@nixpkgs.nixlore.dev>
In-Reply-To: <30429.rc177192394@nixpkgs.nixlore.dev>
References: <30429@nixpkgs.nixlore.dev> <30429.rc177192394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30429#discussion_r177290751
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8173,7 +8173,7 @@ in {
>  
>    google_gax = callPackage ../development/python-modules/google_gax { };
>  
> -  gpg = toPythonModule (pkgs.gpgme.override { withPython=true; });
> +  gpgme = toPythonModule (pkgs.gpgme.override { withPython=true; });

I hesitated between the 2 and ended up with `gpg` because it's `import gpg ` and it's like the official ports for gpg (even if gpgme expose a simpler interface). So I have no problem with changing the name :)
