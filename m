From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] now-cli: init at 11.4.6
Date: Thu, 11 Oct 2018 18:57:05 +0000
Message-ID: <48193.rc224565681@nixpkgs.nixlore.dev>
In-Reply-To: <48193.patch.e3b313bb59f4@nixpkgs.nixlore.dev>
References: <48193@nixpkgs.nixlore.dev> <48193.patch.e3b313bb59f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48193#discussion_r224565681
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/now-cli/default.nix b/pkgs/development/web/now-cli/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    PRELUDE=$(dd if=$out/bin/now skip=$PRELUDE_offset count=22 iflag=count_bytes,skip_bytes status=none)
> +
> +    #TODO: calcuate required adjustment?
> +    PAYLOAD=$(expr 4096 + $PAYLOAD)
> +    PRELUDE=$(expr 4096 + $PRELUDE)
> +
> +    echo -n $PAYLOAD | dd of=$out/bin/now bs=1 seek=$PAYLOAD_offset conv=notrunc
> +    echo -n $PRELUDE | dd of=$out/bin/now bs=1 seek=$PRELUDE_offset conv=notrunc

You can use a function to abstract these two patches
