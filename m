From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pure: 0.66 -> 0.68
Date: Thu, 19 Apr 2018 18:27:10 +0000
Message-ID: <38927.rc182842304@nixpkgs.nixlore.dev>
In-Reply-To: <38927.patch.fa3fecec0ba4@nixpkgs.nixlore.dev>
References: <38927@nixpkgs.nixlore.dev> <38927.patch.fa3fecec0ba4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38927#discussion_r182842304
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/pure/default.nix b/pkgs/development/interpreters/pure/default.nix
> @@ -3,14 +3,12 @@
> [...]
> +  version="0.68";
>    name="${baseName}-${version}";
> -  extension="tar.gz";
>  
>    src = fetchurl {
> -    url="https://bitbucket.org/purelang/${project}/downloads/${name}.${extension}";
> -    sha256="42df6832476e8bee3a7ca179671284c1edd7bc82b71062fa0de62fd2117ee676";
> +    url="https://github.com/agraef/pure-lang/releases/download/${name}/${name}.tar.gz";

Can you rewrite this to use "fetchFromGitHub"?
