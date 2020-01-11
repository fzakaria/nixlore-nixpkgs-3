From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crun: 0.10.6 -> 0.11
Date: Sat, 11 Jan 2020 21:56:14 +0000
Message-ID: <77483.rc365544134@nixpkgs.nixlore.dev>
In-Reply-To: <77483.rc365542925@nixpkgs.nixlore.dev>
References: <77483@nixpkgs.nixlore.dev> <77483.rc365542925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77483#discussion_r365544134
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/crun/default.nix b/pkgs/applications/virtualization/crun/default.nix
> @@ -1,19 +1,16 @@
> [...]
> -    owner = "containers";
> -    repo = pname;
> -    rev = version;
> -    sha256 = "0v1hrlpnln0c976fb0k2ig4jv11qbyzf95z0wy92fd8r8in16rc1";
> -    fetchSubmodules = true;
> +  src = fetchurl {
> +    url = "https://github.com/containers/crun/releases/download/${version}/crun-${version}.tar.gz";
> +    sha256 = "0xn95pqd49wbqh34din5psqvlhdil5m0p3aj3l06zrs3llan54v6";

Using `fetchFromGitHub` needs `fetchSubmodules`, `leaveDotGit` to build and it still doesn't set the version correctly. Using the release tarball seems easier.
