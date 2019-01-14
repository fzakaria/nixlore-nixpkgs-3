From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Mon, 14 Jan 2019 12:46:58 +0000
Message-ID: <53843.rc247478738@nixpkgs.nixlore.dev>
In-Reply-To: <53843.patch.8dc5ff7dcfd1@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev> <53843.patch.8dc5ff7dcfd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#discussion_r247478738
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -263,11 +268,24 @@ in
> [...]
> +            (package.check p && p ? passthru.providedSessions
> +            && p.providedSessions != [] && all isString p.providedSessions)
> +            ''
> +              Package, '${p.name}', didn't specificy any session names, as strings, in
> +              'passthru.providedSessions'. This is required when used as a session package.
> +
> +              The session names can be looked up in:
> +                ${p}/share/xsessions

`assertMsg` worked well, thanks. Added a proper error message for `sessionPackages` which explains what and where things go.
