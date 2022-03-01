From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add support for burp client/server services
Date: Tue, 01 Mar 2022 19:56:34 +0000
Message-ID: <48762.rc817095768@nixpkgs.nixlore.dev>
In-Reply-To: <48762.patch.0a86bcc96891@nixpkgs.nixlore.dev>
References: <48762@nixpkgs.nixlore.dev> <48762.patch.0a86bcc96891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48762#discussion_r817095768
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -353,6 +353,7 @@ in
>        distcc = 321;
>        webdav = 322;
>        pipewire = 323;
> +      burp = 324;

Static ids shouldn't be used anymore, see NixOS/rfcs#52. This was also previously discussed in https://github.com/NixOS/nixpkgs/pull/48762#discussion_r650904181, but I don't think that's a problem, because no chown needs to be run in normal circumstances, since systemd reuses the same dynamic uids for users if possible.
