From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warn differently about collisions of identical paths
Date: Sun, 27 May 2018 17:23:12 +0000
Message-ID: <41144.rc191082934@nixpkgs.nixlore.dev>
In-Reply-To: <41144.patch.388a3b67124e@nixpkgs.nixlore.dev>
References: <41144@nixpkgs.nixlore.dev> <41144.patch.388a3b67124e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41144#discussion_r191082934
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/buildenv/builder.pl b/pkgs/build-support/buildenv/builder.pl
> @@ -110,7 +110,7 @@ sub findFiles {
>      }
>  
>      unless (-d $target && ($oldTarget eq "" || -d $oldTarget)) {
> -        if ($ignoreCollisions) {
> +        if ($ignoreCollisions && !checkCollision($oldTarget, $target)) {

Should we also obey `checkCollisionContents`?
