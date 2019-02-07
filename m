From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: break with a proper error if one path is actually a file
Date: Thu, 07 Feb 2019 09:19:06 +0000
Message-ID: <55372.rc254598141@nixpkgs.nixlore.dev>
In-Reply-To: <55372.patch.40f8546d8c18@nixpkgs.nixlore.dev>
References: <55372@nixpkgs.nixlore.dev> <55372.patch.40f8546d8c18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55372#discussion_r254598141
X-GitHub-Login: FRidh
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

...but should it not be possible?
