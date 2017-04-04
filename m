From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Platform normalization
Date: Tue, 04 Apr 2017 12:06:30 +0000
Message-ID: <24610.rc109644254@nixpkgs.nixlore.dev>
In-Reply-To: <24610.rc109634610@nixpkgs.nixlore.dev>
References: <24610@nixpkgs.nixlore.dev> <24610.rc109634610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24610#discussion_r109644254
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-lib.nix b/pkgs/top-level/release-lib.nix
> @@ -46,6 +46,11 @@ rec {
>    pkgs_x86_64_cygwin = allPackages { system = "x86_64-cygwin"; };
>  
>  
> +  assertTrue = bool:
> +    if bool
> +    then pkgs.runCommand "evaluated-to-true" {} "true"
> +    then pkgs.runCommand "evaluated-to-false" {} "false";

Well, I want each commit to stand on its own so that should be correct from the start!
