From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] now-cli: init at 11.4.6
Date: Thu, 11 Oct 2018 18:59:32 +0000
Message-ID: <48193.rc224566414@nixpkgs.nixlore.dev>
In-Reply-To: <48193.patch.e3b313bb59f4@nixpkgs.nixlore.dev>
References: <48193@nixpkgs.nixlore.dev> <48193.patch.e3b313bb59f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48193#discussion_r224566414
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/now-cli/default.nix b/pkgs/development/web/now-cli/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    PRELUDE_offset=$(expr 20 + $PRELUDE_offset)
> +
> +    PAYLOAD=$(dd if=$out/bin/now skip=$PAYLOAD_offset count=22 iflag=count_bytes,skip_bytes status=none)
> +    PRELUDE=$(dd if=$out/bin/now skip=$PRELUDE_offset count=22 iflag=count_bytes,skip_bytes status=none)
> +
> +    #TODO: calcuate required adjustment?
> +    PAYLOAD=$(expr 4096 + $PAYLOAD)
> +    PRELUDE=$(expr 4096 + $PRELUDE)

Not a fan of these hardcoded numbers, how resilient are these for future updates? Also how did you get these numbers? Would be worth a short comment on that (the 20, 22 and 4096).

I guess it's fine, as long as it runs, if people really want this package.
