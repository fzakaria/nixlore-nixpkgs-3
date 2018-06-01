From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claws-mail: add support for python plugin
Date: Fri, 01 Jun 2018 17:14:07 +0000
Message-ID: <41357.rc192459893@nixpkgs.nixlore.dev>
In-Reply-To: <41357.rc192421886@nixpkgs.nixlore.dev>
References: <41357@nixpkgs.nixlore.dev> <41357.rc192421886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41357#discussion_r192459893
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/claws-mail/default.nix b/pkgs/applications/networking/mailreaders/claws-mail/default.nix
> @@ -41,18 +41,19 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "dev" ];
>  
> -  patches = [ ./mime.patch ];
> +  patches = [ ./mime.patch ./disable-python-detection.patch ];

Without the patch, it checks for python and tries to dlopen libpython27.so during `configure` and fails, therefore disables the python plugin.

Without this check, it still compiles and works fine. The better way might be fixing the check, but on the other hand, we *know* python will be there, since it's a dependency.
