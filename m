From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kupfer: fix broken build
Date: Sat, 04 May 2019 14:31:54 +0000
Message-ID: <60915.rc280983724@nixpkgs.nixlore.dev>
In-Reply-To: <60915.rc280982454@nixpkgs.nixlore.dev>
References: <60915@nixpkgs.nixlore.dev> <60915.rc280982454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60915#discussion_r280983724
X-GitHub-Login: aanderse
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

You are correct. My mistake. Thank you for catching.
