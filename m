From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docui: init at 1.0.3
Date: Wed, 01 May 2019 17:38:23 +0000
Message-ID: <60616.rc280149027@nixpkgs.nixlore.dev>
In-Reply-To: <60616.patch.dde2a4a176f7@nixpkgs.nixlore.dev>
References: <60616@nixpkgs.nixlore.dev> <60616.patch.dde2a4a176f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60616#discussion_r280149027
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/docui/default.nix b/pkgs/tools/misc/docui/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  modSha256 = "1qma9bnd4k594cr5dcv74xns53mhfyl4jsm01chf85dxywjjd9vd";
> +
> +  meta = with stdenv.lib; {
> +    description = "TUI Client for Docker";
> +    homepage = https://github.com/skanehira/docui;
> +    license = licenses.mit;
> +    platforms = platforms.linux;

Does this even build on Darwin? Darwin does not ship with Docker obviously, but it does have docker support through other means. If this compiles on it, we should open it up to Darwin as well.
