From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Fri, 21 Aug 2020 18:02:15 +0000
Message-ID: <49413.rc474847845@nixpkgs.nixlore.dev>
In-Reply-To: <49413.rc473927739@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev> <49413.rc473927739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#discussion_r474847845
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/epgstation/default.nix b/pkgs/applications/video/epgstation/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    runtimeDeps = [ nodejs bash ];
> +  in
> +  ''
> +    mkdir -p $out/{bin,libexec,share/doc/epgstation}
> +
> +    pushd $out/lib/node_modules/EPGStation
> +
> +    npm run build

I see. Maybe it would be "more correct" to make the dependencies its own npm derivation then, but maybe it only adds unnecessary complexity. Just thinking out loud here, not a requirement :)
