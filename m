From: "tristan0x" <tristan0x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enh/boost with numpy extension
Date: Thu, 07 Dec 2017 16:38:18 +0000
Message-ID: <32414.rc155574272@nixpkgs.nixlore.dev>
In-Reply-To: <32414.rc155570409@nixpkgs.nixlore.dev>
References: <32414@nixpkgs.nixlore.dev> <32414.rc155570409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32414#discussion_r155574272
X-GitHub-Login: tristan0x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -10,7 +10,7 @@
>  , enablePIC ? false
>  , enableExceptions ? false
>  , enablePython ? hostPlatform == buildPlatform
> -, enableNumpy ? false, numpy ? null
> +, enableNumpy ? true

numpy is required starting 1.65 because as you can read in the [release notes](http://www.boost.org/users/history/version_1_65_1.html): 

> The boost::python::numeric API has been removed, as it is being obsoleted by boost::python::numpy.

Without numpy extension, it is not possible to manipulate Python array types anymore.
