From: "glittershark" <glittershark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Tue, 01 Sep 2020 15:50:29 +0000
Message-ID: <49413.rc481246268@nixpkgs.nixlore.dev>
In-Reply-To: <49413.patch.36c16fa7e310@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev> <49413.patch.36c16fa7e310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#discussion_r481246268
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/epgstation/default.nix b/pkgs/applications/video/epgstation/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +     --prefix PATH : ${stdenv.lib.makeBinPath runtimeDeps}
> +
> +    popd
> +  '';
> +
> +  meta = with stdenv.lib; drv.meta // {
> +    maintainers = with maintainers; [ midchildan ];
> +    broken = false; # nodePackages.epgstation is purposefully marked as broken

not sure what's going on with this comment. Why is it marked as broken?
