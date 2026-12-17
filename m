From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: fix source and changelog URLs
Date: Thu, 17 Dec 2026 12:39:34 +0000
Message-ID: <603642.rc4962258664@nixpkgs.nixlore.dev>
In-Reply-To: <603642.patch.be787ec9d97c@nixpkgs.nixlore.dev>
References: <603642@nixpkgs.nixlore.dev> <603642.patch.be787ec9d97c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603642#discussion_r4962258664
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217123934.kf6WIshdz1wBGXG38f1-ZYr27cHQGOdDAukhebjARlw@z>

> diff --git a/pkgs/by-name/ta/taldir/package.nix b/pkgs/by-name/ta/taldir/package.nix
> @@ -9,7 +9,7 @@ buildGoModule (finalAttrs: {
>    version = "1.0.5";
>  
>    src = fetchgit {
> -    url = "https://git-www.taler.net/taldir.git";
> +    url = "https://git.taler.net/taldir.git";

This one's failing for me, although it looks like it's an independent failure thanks to some of the referenced submodules not being available. That wants fixing, but shouldn't block this PR.
