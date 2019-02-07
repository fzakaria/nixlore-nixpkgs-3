From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: break with a proper error if one path is actually a file
Date: Thu, 07 Feb 2019 15:04:09 +0000
Message-ID: <55372.rc254719074@nixpkgs.nixlore.dev>
In-Reply-To: <55372.rc254598141@nixpkgs.nixlore.dev>
References: <55372@nixpkgs.nixlore.dev> <55372.rc254598141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55372#discussion_r254719074
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/buildenv/builder.pl b/pkgs/build-support/buildenv/builder.pl
> @@ -84,6 +84,10 @@ sub checkCollision {
>  sub findFiles {
>      my ($relName, $target, $baseName, $ignoreCollisions, $checkCollisionContents, $priority) = @_;
>  
> +    if (-f $target) {
> +        die "Path $target is a file and can't be merged into an environment using pkgs.buildEnv!";

I'd say it shouldn't. If I understand the code right it never worked properly and merging a file with a directory feels wrong.

if you want to have a store path which contains the file from `writeText`, you may want to use `writeTextDir` instead.
