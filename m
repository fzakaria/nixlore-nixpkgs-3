From: "tenten8401" <tenten8401@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Initial home contents
Date: Tue, 12 Jun 2018 12:42:25 +0000
Message-ID: <41858.rc194721789@nixpkgs.nixlore.dev>
In-Reply-To: <41858.patch.b6eb7c13bb12@nixpkgs.nixlore.dev>
References: <41858@nixpkgs.nixlore.dev> <41858.patch.b6eb7c13bb12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41858#discussion_r194721789
X-GitHub-Login: tenten8401
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
> @@ -213,7 +213,15 @@ sub parseUser {
> [...]
> +        my $new_home = 0;
> +        if ( !-e $u->{home} ) {
> +            make_path($u->{home}, { mode => 0700 });
> +            $new_home = 1;
> +        }
> +        if (defined $new_home && $u->{initialHomeContents}) {
> +            system("cp --recursive --preserve=mode --no-preserve=owner $u->{initialHomeContents}/. $u->{home}");
> +            system("chown -R $u->{uid}, $u->{gid}, $u->{home}");

It seems like this is throwing an error for me when testing because of the commas.
![screenshot_20180612_084212](https://user-images.githubusercontent.com/6174343/41291017-8656c516-6e1c-11e8-8cf6-d9cf4c4ebccb.png)

Other than that, it did create my user and copy over the files I was wanting.
