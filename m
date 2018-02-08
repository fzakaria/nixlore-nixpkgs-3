From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] musl-cross, native-musl, cross fixes, oh my!
Date: Thu, 08 Feb 2018 22:59:53 +0000
Message-ID: <34645.rc167094379@nixpkgs.nixlore.dev>
In-Reply-To: <34645.rc167090691@nixpkgs.nixlore.dev>
References: <34645@nixpkgs.nixlore.dev> <34645.rc167090691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34645#discussion_r167094379
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -63,6 +63,18 @@ rec {
>      platform = platforms.fuloong2f_n32;
>    };
>  
> +  muslpi = (removeAttrs raspberryPi [ "libc" ]) // {

Haha, sure thing.  I agree that's nicer/cleaner, I just already feel I touch "unrelated" things in this PR and leaving existing examples as-is seemed easiest way to make it easy for reviewers to see I don't break them :).

Anyway, removed!
