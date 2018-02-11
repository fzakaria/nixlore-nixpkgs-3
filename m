From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bfs: init at 1.2.1
Date: Sun, 11 Feb 2018 14:08:16 +0000
Message-ID: <34845.rc167435952@nixpkgs.nixlore.dev>
In-Reply-To: <34845.patch.0312fe488250@nixpkgs.nixlore.dev>
References: <34845@nixpkgs.nixlore.dev> <34845.patch.0312fe488250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34845#discussion_r167435952
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/bfs/default.nix b/pkgs/tools/system/bfs/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    longDescription = ''
> +      bfs is a variant of the UNIX find command that operates breadth-first rather than
> +      depth-first. It is otherwise intended to be compatible with many versions of find.
> +    '';
> +    homepage = https://github.com/tavianator/bfs;
> +    license = licenses.bsd0;
> +    platforms = platforms.linux;
> +    maintainers = [stdenv.lib.maintainers.yesbox];

The "stdenv.lib" part can be removed here, as you have "with stdenv.lib" above.
