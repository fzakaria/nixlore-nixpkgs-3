From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [19.09] matrix-synapse: 1.11.1 -> 1.12.0
Date: Sun, 29 Mar 2020 02:20:36 +0000
Message-ID: <83516.rc399734480@nixpkgs.nixlore.dev>
In-Reply-To: <83516.rc399704813@nixpkgs.nixlore.dev>
References: <83516@nixpkgs.nixlore.dev> <83516.rc399704813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83516#discussion_r399734480
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/twisted/default.nix b/pkgs/development/python-modules/twisted/default.nix
> @@ -56,5 +56,6 @@ buildPythonPackage rec {
>      '';
>      license = licenses.mit;
>      maintainers = [ ];
> +    knownVulnerabilities = [ "CVE-2020-10108" "CVE-2020-10109" ];

This is how fedora patched 10109 https://src.fedoraproject.org/rpms/python-twisted/c/9248b58fc9b22a159f50759ab4959619dfa04a04?branch=f31 you would have to do some sort of upgrade still. I don't think we can mark it as knownVulnerabilities
