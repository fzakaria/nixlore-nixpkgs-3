From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_cc-wrapper:_use_64=E2=80=90bit_file_and_time_ty?= =?utf-8?q?pes_on_32=E2=80=90bit_platforms?=
Date: Sun, 25 Oct 2026 07:07:01 +0000
Message-ID: <578642.rc4369980650@nixpkgs.nixlore.dev>
In-Reply-To: <578642.patch.cfed6d743104@nixpkgs.nixlore.dev>
References: <578642@nixpkgs.nixlore.dev> <578642.patch.cfed6d743104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578642#discussion_r4369980650
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025070701.oAl0QkU_84kqXpO9tXfaL6MUMhpNuNIH72rQsRLs2XA@z>

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -783,6 +783,12 @@ stdenvNoCC.mkDerivation {
>        + optionalString includeFortifyHeaders' ''
>          include "${fortifyIncludeFlag}" "${fortify-headers}/include" >> $out/nix-support/libc-cflags
>        ''
> +      # Hey, don’t merge this until Emily has written a really great
> +      # comment here. It would be so embarrassing. Seriously, do you
> +      # want this to end up in the Git log for all of eternity?

you are still trying to embarrass emily here btw :P
