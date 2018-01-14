From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: use perl-cross to enable cross-compilation (native build unchanged)
Date: Sun, 14 Jan 2018 05:12:20 +0000
Message-ID: <33578.rc161387636@nixpkgs.nixlore.dev>
In-Reply-To: <33578.rc161386084@nixpkgs.nixlore.dev>
References: <33578@nixpkgs.nixlore.dev> <33578.rc161386084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33578#discussion_r161387636
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/perl-cross/default.nix b/pkgs/development/interpreters/perl-cross/default.nix
> @@ -36,19 +36,21 @@ let common = {perlVersion, perlSha256}:
> [...]
> -    perlVersion = "5.24.2";
> -    perlSha256 = "1x4yj814a79lcarwb3ab6bbcb36hvb5n4ph4zg3yb0nabsjfi6v0";
> -  };
> -
>    perl522 = common {
> -    perlVersion = "5.22.2";
> +    perlVersion = "5.22.4";
>      perlSha256 = "1yk1xn4wmnrf2ph02j28khqarpyr24qwysjzkjnjv7vh5dygb7ms";

Good catch!

After investigating, the answer is actually "no"--it's just that the original hash from the earlier commit
was from 5.22.4 not 5.22.2.  This hash matches the one we're using for this version in the 'normal' perl expression.
