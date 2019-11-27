From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdris2: use python3 for #74295
Date: Wed, 27 Nov 2019 23:28:22 +0000
Message-ID: <74373.rc351535449@nixpkgs.nixlore.dev>
In-Reply-To: <74373.rc351511889@nixpkgs.nixlore.dev>
References: <74373@nixpkgs.nixlore.dev> <74373.rc351511889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74373#discussion_r351535449
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1918,7 +1918,9 @@ in
>  
>    mpdcron = callPackage ../tools/audio/mpdcron { };
>  
> -  mpdris2 = callPackage ../tools/audio/mpdris2 { };
> +  mpdris2 = callPackage ../tools/audio/mpdris2 {
> +    pythonPackages = python3Packages;

I ended up mimicking what the nixpkgs manual shows and what other python applications in nixpkgs do.
