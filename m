From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vdirsyncer: fix build
Date: Sat, 01 Dec 2018 23:43:17 +0000
Message-ID: <51349.rc238080143@nixpkgs.nixlore.dev>
In-Reply-To: <51349.patch.c154ecfc3841@nixpkgs.nixlore.dev>
References: <51349@nixpkgs.nixlore.dev> <51349.patch.c154ecfc3841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51349#discussion_r238080143
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vdirsyncer/default.nix b/pkgs/tools/misc/vdirsyncer/default.nix
> @@ -35,6 +35,13 @@ in pythonPackages.buildPythonApplication rec {
>  
>    checkInputs = with pythonPackages; [ hypothesis pytest pytest-localserver pytest-subtesthack ] ++ [ glibcLocales ];
>  
> +  patches = [
> +    (fetchpatch {
> +      url = https://github.com/pimutils/vdirsyncer/pull/779.patch;

This link is not stable. If you make changes to the PR, the hash will change. Instead you can pick the patches (https://github.com/pimutils/vdirsyncer/pull/779/commits/29417235321c249c65904bc7948b066ef5683aee, https://github.com/pimutils/vdirsyncer/pull/779/commits/22ad88a6b18b0979c5d1f1d610c1d2f8f87f4b89) individually.
