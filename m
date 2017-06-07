From: "sjagoe" <sjagoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grin: Fix build dependencies
Date: Wed, 07 Jun 2017 11:05:20 +0000
Message-ID: <26423.rc120595854@nixpkgs.nixlore.dev>
In-Reply-To: <26423.rc120382084@nixpkgs.nixlore.dev>
References: <26423@nixpkgs.nixlore.dev> <26423.rc120382084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26423#discussion_r120595854
X-GitHub-Login: sjagoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/grin/default.nix b/pkgs/tools/text/grin/default.nix
> @@ -1,16 +1,16 @@
> [...]
>  python2Packages.buildPythonApplication rec {
>    name = "grin-1.2.1";
>    namePrefix = "";
>  
> -  src = fetchurl {
> -    url = "mirror://pypi/g/grin/${name}.tar.gz";
> -    sha256 = "1swzwb17wibam8jszdv98h557hlx44pg6psv6rjz7i33qlxk0fdz";
> +  src = fetchgit {

Thanks, I had forgotten about `fetchFromGitHub`. I'll update shortly.
