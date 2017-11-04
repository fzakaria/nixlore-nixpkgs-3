From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mawk: 1.3.4-20161120 -> 1.3.4-20171017
Date: Sat, 04 Nov 2017 14:13:27 +0000
Message-ID: <31239.rc148931723@nixpkgs.nixlore.dev>
In-Reply-To: <31239.patch.168f5ba7c4cf@nixpkgs.nixlore.dev>
References: <31239@nixpkgs.nixlore.dev> <31239.patch.168f5ba7c4cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31239#discussion_r148931723
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mawk/default.nix b/pkgs/tools/text/mawk/default.nix
> @@ -1,11 +1,14 @@
> [...]
> -  name = "mawk-1.3.4-20161120";
> +  name = "mawk-1.3.4-20171017";
>  
>    src = fetchurl {
> -    url = "ftp://invisible-island.net/mawk/${name}.tgz";
> -    sha256 = "07hc33g2ip7463dravsiz0zwfc8vy4y4jxqvp7rz3hb896xw27in";
> +    urls = [
> +      "ftp://invisible-island.net/mawk/${name}.tgz"

The ftp site seems super slow to me. Perhaps change the order of these so that the https site below comes first?
