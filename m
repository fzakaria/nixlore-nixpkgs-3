From: "Boosted-Bonobo" <Boosted-Bonobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtorrent-rasterbar-1_2_x: 1.2.19 -> 1.2.20; switch to cmake build
Date: Sat, 02 Jan 2027 14:51:29 +0000
Message-ID: <608520.rc5122890804@nixpkgs.nixlore.dev>
In-Reply-To: <608520.rc5117246203@nixpkgs.nixlore.dev>
References: <608520@nixpkgs.nixlore.dev> <608520.rc5117246203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608520#discussion_r5122890804
X-GitHub-Login: Boosted-Bonobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix b/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix
> @@ -1,83 +1,119 @@
> [...]
> +
> +    finalPrefix=''${prefix}
> +
> +    mapfile -t pyFiles < <(find "$out" \
> +      \( -type f -name 'libtorrent*.so' \) \
> +      -o -type d -name 'libtorrent*.egg-info' \
> +      -o -type d -name 'libtorrent*.dist-info')
> +    (( ''${#pyFiles[@]} )) || die "python bindings not found in $out"

I just copied it as the llm gave it, until it built.

If you think I should remove the `die` or change it, I will.

Should I use dieHook instead?
