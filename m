From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eff: 20140928 -> 5.0
Date: Sat, 21 Apr 2018 11:05:07 +0000
Message-ID: <39264.rc183207230@nixpkgs.nixlore.dev>
In-Reply-To: <39264.rc183205374@nixpkgs.nixlore.dev>
References: <39264@nixpkgs.nixlore.dev> <39264.rc183205374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39264#discussion_r183207230
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/eff/default.nix b/pkgs/development/interpreters/eff/default.nix
> @@ -1,20 +1,19 @@
> [...]
> -  name = "eff-20140928";
> +  name = "eff-${version}";
>  
> -  src = fetchgit {
> -    url = "https://github.com/matijapretnar/eff.git";
> -    rev = "90f884a790fddddb51d4d1d3b7c2edf1e8aabb64";
> -    sha256 = "0cqqrpvfw0nrk5d28mkzfvc8yzqxcss0k46bkmqhqjkqq886n2mm";
> +  src = fetchzip {

It has the same semantics, but is it is mainly about consistency with the code base. We also have some tooling that looks for `fetchFromGithub` and interfere additional information.
