From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qbittorrent: 4.1.0 -> 4.1.1
Date: Wed, 30 May 2018 21:26:48 +0000
Message-ID: <41252.rc191928473@nixpkgs.nixlore.dev>
In-Reply-To: <41252.rc191914102@nixpkgs.nixlore.dev>
References: <41252@nixpkgs.nixlore.dev> <41252.rc191914102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41252#discussion_r191928473
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/qbittorrent/default.nix b/pkgs/applications/networking/p2p/qbittorrent/default.nix
> @@ -1,44 +1,45 @@
> [...]
> -  src = fetchurl {
> -    url = "mirror://sourceforge/qbittorrent/${name}.tar.xz";
> -    sha256 = "0fdr74sc31x421sb69vlgal1hxpccjxxk8hrrzz9f5bg4jv895pw";
> +  src = fetchFromGitHub {
> +    rev = "release-${version}";
> +    owner = "qbittorrent";
> +    repo = "qbittorrent";
> +    sha256 = "09bf1jr2sfdps8cb154gjw7zhdcpsamhnfbgacdmkfyd7qgcbykf";

Fixed.
