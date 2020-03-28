From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [19.09] matrix-synapse: 1.11.1 -> 1.12.0
Date: Sat, 28 Mar 2020 20:19:59 +0000
Message-ID: <83516.rc399705207@nixpkgs.nixlore.dev>
In-Reply-To: <83516.rc399704813@nixpkgs.nixlore.dev>
References: <83516@nixpkgs.nixlore.dev> <83516.rc399704813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83516#discussion_r399705207
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/twisted/default.nix b/pkgs/development/python-modules/twisted/default.nix
> @@ -56,5 +56,6 @@ buildPythonPackage rec {
>      '';
>      license = licenses.mit;
>      maintainers = [ ];
> +    knownVulnerabilities = [ "CVE-2020-10108" "CVE-2020-10109" ];

Yes.

And this is basically the main reason I asked for input before merging/pushing: the thing is, to fix this package (by bumping it), it's necessary to fix several dependencies (and as you can see this affects even pytest in the end) and I'm not even sure if there's an even bigger fallout after this. So in the end, I'm absolutely not sure what's the best (acceptable) solution here :)
