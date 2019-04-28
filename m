From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: Don't warn about collisions if contents match when ignoreCollisions=true.
Date: Sun, 28 Apr 2019 21:51:27 +0000
Message-ID: <60365.rc279213766@nixpkgs.nixlore.dev>
In-Reply-To: <60365.patch.8734c750cbb1@nixpkgs.nixlore.dev>
References: <60365@nixpkgs.nixlore.dev> <60365.patch.8734c750cbb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60365#discussion_r279213766
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/buildenv/builder.pl b/pkgs/build-support/buildenv/builder.pl
> @@ -122,14 +122,15 @@ sub findFiles {
> [...]
> -            die "collision between `$target' and `$oldTarget'\n";
> +        if (!$checkCollisionContents || !checkCollision($oldTarget, $target)) {
> +            my $collisionMessage = "collision between `$target' and `$oldTarget'\n";
> +            if ($ignoreCollisions) {
> +                warn $collisionMessage;
> +            } else {
> +                die $collisionMessage;
> +            }

Updated.
