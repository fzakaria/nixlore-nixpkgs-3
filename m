From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faustlive: init at 2017-12-05
Date: Thu, 23 Aug 2018 19:04:09 +0000
Message-ID: <45493.rc212423015@nixpkgs.nixlore.dev>
In-Reply-To: <45493.patch.7ef0a74d1b80@nixpkgs.nixlore.dev>
References: <45493@nixpkgs.nixlore.dev> <45493.patch.7ef0a74d1b80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45493#discussion_r212423015
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/faust/faustlive.nix b/pkgs/applications/audio/faust/faustlive.nix
> @@ -0,0 +1,48 @@
> [...]
> +, coreutils
> +, which 
> +}:
> +
> +stdenv.mkDerivation rec {
> +    name = "faustlive-${version}";
> +    version = "2017-12-05";
> +    src = fetchgit {

Here I will suggest to use `fetchFromGitHub`. It is a less general function than fetchgit. It is always a better idea to use specialized fetchers, it reduces the "mental load". 

You can look at this code as an example (yes, it's mine!):

https://github.com/NixOS/nixpkgs/blob/4a553dc247e80b3361da31cff4e25d62a60a75b4/pkgs/development/compilers/jwasm/default.nix#L9-L14
