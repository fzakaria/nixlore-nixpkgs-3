From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kupfer: fix broken build
Date: Sat, 04 May 2019 13:48:54 +0000
Message-ID: <60915.rc280982454@nixpkgs.nixlore.dev>
In-Reply-To: <60915.patch.fc32b49933ed@nixpkgs.nixlore.dev>
References: <60915@nixpkgs.nixlore.dev> <60915.patch.fc32b49933ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60915#discussion_r280982454
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kupfer/default.nix b/pkgs/applications/misc/kupfer/default.nix
> @@ -14,12 +14,14 @@
> [...]
>  
>  buildPythonApplication rec {
> -  name = "kupfer-${version}";
> +  pname = "kupfer";
>    version = "319";
>  
> -  src = fetchurl {
> -    url = "https://github.com/kupferlauncher/kupfer/releases/download/v${version}/kupfer-v${version}.tar.xz";

This is a dist tarball, not a repo snapshot. Will this not break the application version information?
