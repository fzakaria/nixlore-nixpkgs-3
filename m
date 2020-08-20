From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Thu, 20 Aug 2020 13:48:53 +0000
Message-ID: <49413.rc473994567@nixpkgs.nixlore.dev>
In-Reply-To: <49413.rc473927739@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev> <49413.rc473927739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#discussion_r473994567
X-GitHub-Login: midchildan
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

Yes, because I want this to run after `npm install`.
