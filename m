From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-tweak: init at 20.10.0
Date: Sun, 26 Apr 2020 18:38:54 +0000
Message-ID: <85955.rc415372724@nixpkgs.nixlore.dev>
In-Reply-To: <85955.rc415369675@nixpkgs.nixlore.dev>
References: <85955@nixpkgs.nixlore.dev> <85955.rc415369675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85955#discussion_r415372724
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/mate/mate-tweak/default.nix b/pkgs/desktops/mate/mate-tweak/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  dontWrapGApps = true;
> +
> +  postPatch = ''
> +    # mate-tweak hardcodes absolute paths everywhere. Nuke from orbit.
> +    find . -type f -exec sed -i \
> +      -e s,/usr/lib/mate-tweak,$out/lib/mate-tweak,g \
> +      {} +
> +  '';

I've talked with @luc65r and the result was that it would be a lot of work to actually fix every usecase and that making it work on mate properly should be enough for shipping
