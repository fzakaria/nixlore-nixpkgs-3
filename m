From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yabar: minor derivation improvements
Date: Tue, 12 Sep 2017 19:54:40 +0000
Message-ID: <29184.rc138449177@nixpkgs.nixlore.dev>
In-Reply-To: <29184.rc138130167@nixpkgs.nixlore.dev>
References: <29184@nixpkgs.nixlore.dev> <29184.rc138130167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29184#discussion_r138449177
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/yabar/default.nix b/pkgs/applications/window-managers/yabar/default.nix
> @@ -1,38 +1,8 @@
> [...]
> -  meta = with stdenv.lib; {
> -    description = "A modern and lightweight status bar for X window managers";
> -    homepage    = "https://github.com/geommer/yabar";
> -    license     = licenses.mit;
> -    platforms   = platforms.linux;
> -  };
> -}
> +  rev = "d3934344ba27f5bdf122bf74daacee6d49284dab";

Sorry, just noticed you had changed it. I still think it is a good idea to use `rev = version;` to avoid future mistakes :-)
