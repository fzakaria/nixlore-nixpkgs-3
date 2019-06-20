From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xtrace: 1.3.1 -> 1.4.0
Date: Thu, 20 Jun 2019 23:50:46 +0000
Message-ID: <63592.rc296053380@nixpkgs.nixlore.dev>
In-Reply-To: <63592.rc296029951@nixpkgs.nixlore.dev>
References: <63592@nixpkgs.nixlore.dev> <63592.rc296029951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63592#discussion_r296053380
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xtrace/default.nix b/pkgs/tools/X11/xtrace/default.nix
> @@ -1,28 +1,23 @@
> [...]
> +let version = "1.4.0";
> +in stdenv.mkDerivation {
>    name = "xtrace-${version}";
> -  src = fetchgit {
> -    url = "git://git.debian.org/xtrace/xtrace.git";
> -    rev = "refs/tags/xtrace-1.3.1";
> -    sha256 = "1g26hr6rl7bbb9cwqk606nbbapslq3wnsy8j28azrgi8hgfqhjfi";
> +  src = fetchurl {

Oh, we have that too now ! I wonder what is the point of turning a simple url into five different attributes, but... Here is the updated PR ;-).

PS: May I suggest https://github.com/NixOS/nixpkgs/pull/63596 in the meantime ?
