From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warn differently about collisions of identical paths
Date: Thu, 16 Aug 2018 05:59:53 +0000
Message-ID: <41144.rc210484054@nixpkgs.nixlore.dev>
In-Reply-To: <41144.patch.388a3b67124e@nixpkgs.nixlore.dev>
References: <41144@nixpkgs.nixlore.dev> <41144.patch.388a3b67124e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41144#discussion_r210484054
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/buildenv/builder.pl b/pkgs/build-support/buildenv/builder.pl
> @@ -111,7 +111,11 @@ sub findFiles {
>  
>      unless (-d $target && ($oldTarget eq "" || -d $oldTarget)) {
>          if ($ignoreCollisions) {
> -            warn "collision between `$target' and `$oldTarget'\n" if $ignoreCollisions == 1;
> +            if (checkCollision($oldTarget, $target)) {
> +                print STDERR "collision between identical paths `$target' and `$oldTarget'\n";

```
"collision between paths $target' and `$oldTarget with identical content\n"
```

is more precise, since the paths are not identical itself.
