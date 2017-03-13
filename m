From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pip tools
Date: Mon, 13 Mar 2017 14:34:18 +0000
Message-ID: <23801.rc105674229@nixpkgs.nixlore.dev>
In-Reply-To: <23801.rc105673846@nixpkgs.nixlore.dev>
References: <23801@nixpkgs.nixlore.dev> <23801.rc105673846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23801#discussion_r105674229
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pip-tools.nix b/pkgs/development/tools/pip-tools.nix
> @@ -1,16 +1,25 @@
> [...]
> -  src = pythonPackages.fetchPypi {
> -    inherit pname version;
> -    sha256 = "0np4zla3jvxw1fpdynkwl6071j810ykbir949c2j5i2qy0a7ay4i";
> +  src = fetchFromGitHub {
> +    owner = "jazzband";
> +    repo = "pip-tools";
> +    rev = version;
> +    sha256 = "09rbgzj71bfp1x1jfr1zx3vax4qjbw5l6vcd3fqvshsdvg9lcnpx";

likely because the archive does not contain the tests. See the title of the commit.
