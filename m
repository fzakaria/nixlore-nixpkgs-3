From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix source root locations.
Date: Thu, 02 Nov 2017 13:56:08 +0000
Message-ID: <31132.rc148538983@nixpkgs.nixlore.dev>
In-Reply-To: <31132.patch.8904ce343a67@nixpkgs.nixlore.dev>
References: <31132@nixpkgs.nixlore.dev> <31132.patch.8904ce343a67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31132#discussion_r148538983
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/puddletag/default.nix b/pkgs/applications/audio/puddletag/default.nix
> @@ -11,7 +11,9 @@ python2Packages.buildPythonApplication rec {
>      sha256 = "1g6wa91awy17z5b704yi9kfynnvfm9lkrvpfvwccscr1h8s3qmiz";
>    };
>  
> -  sourceRoot = "source/source";
> +  setSourceRoot = ''
> +    sourceRoot=$(echo */source)
> +  '';

It's been suggested not to use "source" directly - https://github.com/NixOS/nixpkgs/pull/31106#issuecomment-341266441 - hence I changed it as per the comment.
