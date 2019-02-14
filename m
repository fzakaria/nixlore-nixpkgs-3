From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] planner: unstable-2018-03-25 -> unstable-2019-02-13
Date: Thu, 14 Feb 2019 09:57:43 +0000
Message-ID: <55737.rc256761792@nixpkgs.nixlore.dev>
In-Reply-To: <55737.patch.5cb13523a4f7@nixpkgs.nixlore.dev>
References: <55737@nixpkgs.nixlore.dev> <55737.patch.5cb13523a4f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55737#discussion_r256761792
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/planner/default.nix b/pkgs/applications/office/planner/default.nix
> @@ -45,9 +43,15 @@ in stdenv.mkDerivation {
> [...]
> +    python27Packages.pygtk
>    ];
>  
>    preConfigure = ''./autogen.sh'';
> +  configureFlags = [
> +    "--enable-python"
> +    "--enable-python-plugin"
> +#    "--enable-simple-priority-scheduling"

Delete commented out code.
