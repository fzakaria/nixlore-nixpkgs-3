From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: Don't warn about collisions if contents match when ignoreCollisions=true.
Date: Sun, 28 Apr 2019 18:03:31 +0000
Message-ID: <60365.rc279205478@nixpkgs.nixlore.dev>
In-Reply-To: <60365.rc279203982@nixpkgs.nixlore.dev>
References: <60365@nixpkgs.nixlore.dev> <60365.rc279203982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60365#discussion_r279205478
X-GitHub-Login: ambrop72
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

Okay, I will update. This is the default so NixOS system-path would not even need to be changed.
