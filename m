From: "jirkadanek" <jirkadanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mono: remove outdated workaround; pythonPackages.pythonnet: 2.3.0 -> 2.4.0
Date: Wed, 07 Aug 2019 14:52:03 +0000
Message-ID: <65875.rc311598382@nixpkgs.nixlore.dev>
In-Reply-To: <65875.rc311595523@nixpkgs.nixlore.dev>
References: <65875@nixpkgs.nixlore.dev> <65875.rc311595523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65875#discussion_r311598382
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mono/generic.nix b/pkgs/development/compilers/mono/generic.nix
> @@ -20,9 +22,6 @@ stdenv.mkDerivation rec {
>  
>    NIX_LDFLAGS = if stdenv.isDarwin then "" else "-lgcc_s" ;
>  
> -  # To overcome the bug https://bugzilla.novell.com/show_bug.cgi?id=644723
> -  dontDisableStatic = true;

I did nix-review and all compiled and what I tried to run worked well, or at least no worse than before. Notice the bugzilla is quite ancient. I removed it based on suggestion in https://github.com/NixOS/nixpkgs/pull/58797#issuecomment-489521629.
