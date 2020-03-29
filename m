From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [19.09] matrix-synapse: 1.11.1 -> 1.12.0
Date: Sun, 29 Mar 2020 07:27:06 +0000
Message-ID: <83516.rc399758313@nixpkgs.nixlore.dev>
In-Reply-To: <83516.rc399704813@nixpkgs.nixlore.dev>
References: <83516@nixpkgs.nixlore.dev> <83516.rc399704813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83516#discussion_r399758313
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/twisted/default.nix b/pkgs/development/python-modules/twisted/default.nix
> @@ -56,5 +56,6 @@ buildPythonPackage rec {
>      '';
>      license = licenses.mit;
>      maintainers = [ ];
> +    knownVulnerabilities = [ "CVE-2020-10108" "CVE-2020-10109" ];

This is why it is so important we update all our core packages before doing a release. Apparently the twisted version here was already quite dated, so patching it is tough.
