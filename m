From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: Don't warn about collisions if contents match when ignoreCollisions=true.
Date: Sun, 28 Apr 2019 17:24:24 +0000
Message-ID: <60365.rc279203982@nixpkgs.nixlore.dev>
In-Reply-To: <60365.patch.8734c750cbb1@nixpkgs.nixlore.dev>
References: <60365@nixpkgs.nixlore.dev> <60365.patch.8734c750cbb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60365#discussion_r279203982
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/buildenv/builder.pl b/pkgs/build-support/buildenv/builder.pl
> @@ -123,7 +123,12 @@ sub findFiles {
>  
>      unless (-d $target && ($oldTarget eq "" || -d $oldTarget)) {
>          if ($ignoreCollisions) {
> -            warn "collision between `$target' and `$oldTarget'\n" if $ignoreCollisions == 1;
> +            # Warn only if the contents differ. This reduces performance but prevents
> +            # spamming users with false-positive warnings. It also allows developers
> +            # to find real collisions that should be addressed.
> +            if (!checkCollision($oldTarget, $target)) {

This should only happen when checkCollisionContents is set to true
