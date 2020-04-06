From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Wine series3
Date: Mon, 06 Apr 2020 23:38:53 +0000
Message-ID: <71216.rc404451863@nixpkgs.nixlore.dev>
In-Reply-To: <71216.rc404449138@nixpkgs.nixlore.dev>
References: <71216@nixpkgs.nixlore.dev> <71216.rc404449138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71216#discussion_r404451863
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/wine/sources.nix b/pkgs/misc/emulators/wine/sources.nix
> @@ -12,6 +12,31 @@ let fetchurl = args@{url, sha256, ...}:
>    pkgs.fetchFromGitHub { inherit owner repo rev sha256; } // args;
>  in rec {
>  
> +  series3 = fetchurl rec {

Also, we could really use a comment with a list of upstream bugs that prevent wine 5 from working in your case.
