From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixuser: declarative user environments
Date: Sun, 15 Jan 2017 18:55:40 +0000
Message-ID: <9250.rc96144948@nixpkgs.nixlore.dev>
In-Reply-To: <9250@nixpkgs.nixlore.dev>
References: <9250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9250#discussion_r96144948
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixup/modules/nixup/nixup-resources.sh b/nixup/modules/nixup/nixup-resources.sh
> @@ -0,0 +1,124 @@
> +#! @shell@
> +
> +rmEmptyDirectories () {
> +	BASE=$1
> +	DIR=$2
> +	if [ "$DIR" != "." -a -d "$BASE/$DIR" ]; then
> +		if [ ! "$(@coreutils@/bin/ls -A $BASE/$DIR)" ]; then
> +			@coreutils@/bin/rm -rf $BASE/$DIR

This can instead be done with `rmdir` without the `if`, since that will error out if the dir is missing or not empty.
