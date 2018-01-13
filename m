From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flootty: init at 3.2.1
Date: Sat, 13 Jan 2018 12:18:46 +0000
Message-ID: <33793.rc161370999@nixpkgs.nixlore.dev>
In-Reply-To: <33793.patch.d40d41ef51cb@nixpkgs.nixlore.dev>
References: <33793@nixpkgs.nixlore.dev> <33793.patch.d40d41ef51cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33793#discussion_r161370999
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -225,6 +225,8 @@ in {
>  
>    diff-match-patch = callPackage ../development/python-modules/diff-match-patch { };
>  
> +  flootty = callPackage ../development/python-modules/flootty { };

This does not look like a python library to me. If that is the case please move it out of this module as we build `pythonPackages` against multiple python versions.
