From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove paxutils
Date: Sat, 22 Dec 2018 11:35:51 +0000
Message-ID: <52661.rc243734293@nixpkgs.nixlore.dev>
In-Reply-To: <52661@nixpkgs.nixlore.dev>
References: <52661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52661#discussion_r243734293
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15023,12 +15023,6 @@ in
>  
>    pam_usb = callPackage ../os-specific/linux/pam_usb { };
>  
> -  paxctl = callPackage ../os-specific/linux/paxctl { };
> -
> -  paxtest = callPackage ../os-specific/linux/paxtest { };

I think that leaving at least paxtest and maybe even paxctl makes sense; the former can be used to assess whether vanilla mitigations are able to catch stuff covered by PaX, which I find useful (given the ongoing effort to backport/lift features from grsec/pax).
