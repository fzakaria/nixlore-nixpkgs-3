From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warn differently about collisions of identical paths
Date: Mon, 25 Mar 2019 19:34:53 +0000
Message-ID: <41144.rc268816744@nixpkgs.nixlore.dev>
In-Reply-To: <41144.rc210483838@nixpkgs.nixlore.dev>
References: <41144@nixpkgs.nixlore.dev> <41144.rc210483838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41144#discussion_r268816744
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/buildenv/builder.pl b/pkgs/build-support/buildenv/builder.pl
> @@ -111,7 +111,11 @@ sub findFiles {
>  
>      unless (-d $target && ($oldTarget eq "" || -d $oldTarget)) {
>          if ($ignoreCollisions) {
> -            warn "collision between `$target' and `$oldTarget'\n" if $ignoreCollisions == 1;

Therefore I think it makes sense to keep the `if $ignoreCollisions == 1` in both cases

*edit* I mean that it should be refactored so `== 1` is always checked, of course. :)
