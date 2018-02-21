From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapraid: 11.1 -> 11.2
Date: Wed, 21 Feb 2018 14:11:22 +0000
Message-ID: <35272.rc169647375@nixpkgs.nixlore.dev>
In-Reply-To: <35272.rc169646845@nixpkgs.nixlore.dev>
References: <35272@nixpkgs.nixlore.dev> <35272.rc169646845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35272#discussion_r169647375
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/snapraid/default.nix b/pkgs/tools/filesystems/snapraid/default.nix
> @@ -1,19 +1,21 @@
> [...]
> -    sha256 = "1vgyiagn6qvyyz4jkf8pzlg0w9apb6mzza97a9x03p82fav2afx0";
> +  src = fetchgit {
> +    url = "https://github.com/amadvance/snapraid";
> +    rev = "refs/tags/v${version}";
> +    sha256 = "05hq1478k61pa1hzg6xjaw63z6nba3yd7k2fxsxpb1fw06j5ywmj";
> +    # needed by git for determining the version number
> +    deepClone = true;
> +    leaveDotGit = true;

You can simple say `VERSION=version;` in nix to make it a environment variable: https://github.com/amadvance/snapraid/blob/f31dfada3e52e03487d4f68cfacb3b984381385b/autover.sh#L14
