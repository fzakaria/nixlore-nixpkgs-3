From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warn differently about collisions of identical paths
Date: Sun, 27 May 2018 17:35:36 +0000
Message-ID: <41144.rc191083244@nixpkgs.nixlore.dev>
In-Reply-To: <41144.rc191082934@nixpkgs.nixlore.dev>
References: <41144@nixpkgs.nixlore.dev> <41144.rc191082934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41144#discussion_r191083244
X-GitHub-Login: jerith666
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

my reading of the code is that we have three possibilities:

1. ignore collisions with a warning
2. silently allow collisions, only if file contents are identical
3. don't allow any collisions at all

`ignoreCollisions` tells us if we're in case 1 or not.  Then only if not, `checkCollisionContents` tells us if we're in 2 or 3.

Since all I'm aiming for is silencing meaningless warnings in case 1, I didn't think `checkCollisionContents` was relevant.
